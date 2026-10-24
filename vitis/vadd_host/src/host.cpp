// Live dual-camera capture + PL processing benchmark.
//
// Continuously pulls hardware-triggered frame pairs from the two FLIR
// Blackfly S cameras (BFS-U3-13Y3C-C), feeds each pair into the
// "depth_kernel" PL accelerator (currently still the placeholder invert; see
// vadd_vadd/src/depth_kernel.cpp), and reports acquisition/compute timing.
//
// Trigger wiring/config is the hardware side of this (PL-generated PWM into
// both cameras' Line0, see the project plan's Part A/B) - this program
// assumes that's already in place and just configures each camera to listen
// for it, per Part B of the plan. It does not generate the trigger itself.
//
// NOT independently verified against real camera hardware - Spinnaker node
// names/behavior and the frame-pairing approach below are the most likely
// things to need adjustment once this actually runs against the cameras.

#include <algorithm>
#include <chrono>
#include <csignal>
#include <cstring>
#include <deque>
#include <iostream>
#include <numeric>
#include <string>

#include "Spinnaker.h"
#include "SpinGenApi/SpinnakerGenApi.h"

#include "xrt/xrt_bo.h"
#include "xrt/xrt_device.h"
#include "xrt/xrt_kernel.h"

using namespace Spinnaker;
using namespace Spinnaker::GenApi;
using namespace Spinnaker::GenICam;

namespace {

volatile std::sig_atomic_t g_stop = 0;
void handle_sigint(int) { g_stop = 1; }

// Configures one camera for external hardware trigger on Line0, FrameStart,
// rising edge - per Part B of the plan. Node names/behavior should be
// re-verified against this camera's actual GenICam XML; see the plan's
// "verify, don't assume" list (LineMode, TriggerOverlap).
void configure_external_trigger(CameraPtr cam) {
    INodeMap& nodeMap = cam->GetNodeMap();

    CEnumerationPtr ptrTriggerMode = nodeMap.GetNode("TriggerMode");
    if (!IsAvailable(ptrTriggerMode) || !IsWritable(ptrTriggerMode)) {
        throw std::runtime_error("TriggerMode node not available/writable");
    }
    ptrTriggerMode->SetIntValue(ptrTriggerMode->GetEntryByName("Off")->GetValue());

    CEnumerationPtr ptrTriggerSelector = nodeMap.GetNode("TriggerSelector");
    ptrTriggerSelector->SetIntValue(ptrTriggerSelector->GetEntryByName("FrameStart")->GetValue());

    CEnumerationPtr ptrTriggerSource = nodeMap.GetNode("TriggerSource");
    ptrTriggerSource->SetIntValue(ptrTriggerSource->GetEntryByName("Line0")->GetValue());

    CEnumerationPtr ptrTriggerActivation = nodeMap.GetNode("TriggerActivation");
    ptrTriggerActivation->SetIntValue(ptrTriggerActivation->GetEntryByName("RisingEdge")->GetValue());

    CEnumerationPtr ptrAcquisitionMode = nodeMap.GetNode("AcquisitionMode");
    ptrAcquisitionMode->SetIntValue(ptrAcquisitionMode->GetEntryByName("Continuous")->GetValue());

    ptrTriggerMode->SetIntValue(ptrTriggerMode->GetEntryByName("On")->GetValue());
}

// Rolling window of millisecond samples for a simple mean/max report.
class RollingStat {
public:
    explicit RollingStat(size_t window) : window_(window) {}

    void add(double ms) {
        samples_.push_back(ms);
        if (samples_.size() > window_) samples_.pop_front();
    }

    double mean() const {
        if (samples_.empty()) return 0.0;
        return std::accumulate(samples_.begin(), samples_.end(), 0.0) / samples_.size();
    }

    double max() const {
        if (samples_.empty()) return 0.0;
        return *std::max_element(samples_.begin(), samples_.end());
    }

private:
    size_t window_;
    std::deque<double> samples_;
};

double ms_since(const std::chrono::steady_clock::time_point& start) {
    return std::chrono::duration<double, std::milli>(
               std::chrono::steady_clock::now() - start)
        .count();
}

}  // namespace

int main(int argc, char** argv) {
    if (argc != 2) {
        std::cout << "Usage: " << argv[0] << " <xclbin>\n";
        return EXIT_FAILURE;
    }
    std::string xclbin_path = argv[1];

    std::signal(SIGINT, handle_sigint);

    // --- Spinnaker camera setup ---
    SystemPtr system = System::GetInstance();
    CameraList camList = system->GetCameras();

    if (camList.GetSize() < 2) {
        std::cerr << "ERROR: expected 2 cameras, found " << camList.GetSize() << "\n";
        camList.Clear();
        system->ReleaseInstance();
        return EXIT_FAILURE;
    }

    // NOTE: which physical camera (left/right) ends up at index 0 vs 1
    // depends on USB enumeration order, not anything electrical - verify
    // against each camera's serial number (GetUniqueID()) and fix the
    // mapping here once you know which is which on your rig.
    CameraPtr camLeft = camList.GetByIndex(0);
    CameraPtr camRight = camList.GetByIndex(1);

    camLeft->Init();
    camRight->Init();

    configure_external_trigger(camLeft);
    configure_external_trigger(camRight);

    camLeft->BeginAcquisition();
    camRight->BeginAcquisition();

    std::cout << "Both cameras configured for external trigger and acquiring.\n";
    std::cout << "Left:  " << camLeft->GetUniqueID() << "\n";
    std::cout << "Right: " << camRight->GetUniqueID() << "\n";

    // Spinnaker 4.4 moved pixel-format conversion out of ImagePtr and into a
    // dedicated ImageProcessor object (IImage::Convert no longer exists) -
    // one instance, reused every frame rather than per-frame.
    ImageProcessor imageProcessor;
    imageProcessor.SetColorProcessing(SPINNAKER_COLOR_PROCESSING_ALGORITHM_NEAREST_NEIGHBOR);

    // --- XRT setup, once ---
    auto device = xrt::device(0);
    auto uuid = device.load_xclbin(xclbin_path);
    auto kernel = xrt::kernel(device, uuid, "depth_kernel");

    // Buffers are allocated lazily on the first frame once width/height are
    // known from the camera, then reused for every subsequent frame -
    // allocating per-frame would make the benchmark measure the allocator,
    // not the acquisition/compute pipeline.
    bool buffers_ready = false;
    size_t img_size_bytes = 0;
    xrt::bo bo_left_in, bo_left_out, bo_right_in, bo_right_out;
    unsigned char* bo_left_in_map = nullptr;
    unsigned char* bo_right_in_map = nullptr;

    RollingStat kernel_latency_ms(100);
    RollingStat end_to_end_ms(100);
    auto window_start = std::chrono::steady_clock::now();
    size_t frames_this_window = 0;
    size_t frame_count = 0;

    constexpr unsigned kGetImageTimeoutMs = 2000;

    while (!g_stop) {
        auto t_capture_start = std::chrono::steady_clock::now();

        // Simplification (flagged in the plan): pairs frames by issuing
        // GetNextImage() on each camera in sequence rather than matching on
        // a frame/trigger counter. Since both cameras fire from the same
        // electrical trigger edge, frames should arrive close together in
        // practice - but this doesn't detect a dropped frame on one camera
        // throwing the pairing off by one. Revisit once real hardware shows
        // whether that actually happens at your target frame rate.
        ImagePtr imgLeft, imgRight;
        try {
            imgLeft = camLeft->GetNextImage(kGetImageTimeoutMs);
            imgRight = camRight->GetNextImage(kGetImageTimeoutMs);
        } catch (const Spinnaker::Exception& e) {
            std::cerr << "GetNextImage failed: " << e.what() << "\n";
            continue;
        }

        if (imgLeft->IsIncomplete() || imgRight->IsIncomplete()) {
            std::cerr << "Incomplete frame, skipping pair\n";
            imgLeft->Release();
            imgRight->Release();
            continue;
        }

        ImagePtr convLeft = imageProcessor.Convert(imgLeft, PixelFormat_Mono8);
        ImagePtr convRight = imageProcessor.Convert(imgRight, PixelFormat_Mono8);

        int width = static_cast<int>(convLeft->GetWidth());
        int height = static_cast<int>(convLeft->GetHeight());

        if (!buffers_ready) {
            img_size_bytes = static_cast<size_t>(width) * height;
            bo_left_in = xrt::bo(device, img_size_bytes, kernel.group_id(0));
            bo_left_out = xrt::bo(device, img_size_bytes, kernel.group_id(1));
            bo_right_in = xrt::bo(device, img_size_bytes, kernel.group_id(2));
            bo_right_out = xrt::bo(device, img_size_bytes, kernel.group_id(3));
            bo_left_in_map = bo_left_in.map<unsigned char*>();
            bo_right_in_map = bo_right_in.map<unsigned char*>();
            buffers_ready = true;
            std::cout << "Allocated XRT buffers for " << width << "x" << height << " frames\n";
        }

        std::memcpy(bo_left_in_map, convLeft->GetData(), img_size_bytes);
        std::memcpy(bo_right_in_map, convRight->GetData(), img_size_bytes);

        imgLeft->Release();
        imgRight->Release();

        bo_left_in.sync(XCL_BO_SYNC_BO_TO_DEVICE);
        bo_right_in.sync(XCL_BO_SYNC_BO_TO_DEVICE);

        auto t_kernel_start = std::chrono::steady_clock::now();
        auto run = kernel(bo_left_in, bo_left_out, bo_right_in, bo_right_out, width, height);
        run.wait();
        double kernel_ms = ms_since(t_kernel_start);

        bo_left_out.sync(XCL_BO_SYNC_BO_FROM_DEVICE);
        bo_right_out.sync(XCL_BO_SYNC_BO_FROM_DEVICE);

        double end_to_end_ms_sample = ms_since(t_capture_start);

        kernel_latency_ms.add(kernel_ms);
        end_to_end_ms.add(end_to_end_ms_sample);
        ++frame_count;
        ++frames_this_window;

        double window_elapsed_s = std::chrono::duration<double>(
                                       std::chrono::steady_clock::now() - window_start)
                                       .count();
        if (window_elapsed_s >= 1.0) {
            double fps = frames_this_window / window_elapsed_s;
            std::cout << "frame=" << frame_count << " fps=" << fps
                      << " kernel_ms(mean/max)=" << kernel_latency_ms.mean() << "/"
                      << kernel_latency_ms.max()
                      << " e2e_ms(mean/max)=" << end_to_end_ms.mean() << "/"
                      << end_to_end_ms.max() << "\n";
            window_start = std::chrono::steady_clock::now();
            frames_this_window = 0;
        }
    }

    std::cout << "Stopping (" << frame_count << " frames captured)...\n";
    camLeft->EndAcquisition();
    camRight->EndAcquisition();
    camLeft->DeInit();
    camRight->DeInit();

    camLeft = nullptr;
    camRight = nullptr;
    camList.Clear();
    system->ReleaseInstance();

    return EXIT_SUCCESS;
}
