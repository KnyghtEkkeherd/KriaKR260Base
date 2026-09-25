#include <iostream>
#include <vector>
#include <cstring>

#define STB_IMAGE_IMPLEMENTATION
#include "stb_image.h"
#define STB_IMAGE_WRITE_IMPLEMENTATION
#include "stb_image_write.h"

#include "xrt/xrt_bo.h"
#include "xrt/xrt_device.h"
#include "xrt/xrt_kernel.h"

int main(int argc, char** argv) {

    if (argc != 3) {
        std::cout << "Usage: " << argv[0] << " <xclbin> <image_path>\n";
        return EXIT_FAILURE;
    }

    std::string xclbin_path = argv[1];
    std::string image_path  = argv[2];

    // --- Load the test image as 8-bit grayscale ---
    int width, height, channels;
    unsigned char* img_data = stbi_load(image_path.c_str(), &width, &height, &channels, 1);

    if (!img_data) {
        std::cerr << "ERROR: Could not load image: " << image_path << "\n";
        return EXIT_FAILURE;
    }
    std::cout << "Loaded image: " << width << "x" << height
              << " (" << channels << " channels, converted to 1)\n";

    size_t img_size_bytes = static_cast<size_t>(width) * height;

    // --- Set up XRT device and kernel ---
    auto device = xrt::device(0);
    auto uuid   = device.load_xclbin(xclbin_path);
    auto kernel = xrt::kernel(device, uuid, "depth_kernel");

    // --- Allocate buffers ---
    auto bo_in  = xrt::bo(device, img_size_bytes, kernel.group_id(0));
    auto bo_out = xrt::bo(device, img_size_bytes, kernel.group_id(1));

    // --- Copy image into input buffer ---
    auto bo_in_map = bo_in.map<unsigned char*>();
    std::memcpy(bo_in_map, img_data, img_size_bytes);
    stbi_image_free(img_data);

    bo_in.sync(XCL_BO_SYNC_BO_TO_DEVICE);

    // --- Run kernel ---
    std::cout << "Running kernel...\n";
    auto run = kernel(bo_in, bo_out, width, height);
    run.wait();

    // --- Read back result ---
    bo_out.sync(XCL_BO_SYNC_BO_FROM_DEVICE);
    auto bo_out_map = bo_out.map<unsigned char*>();

    std::cout << "Sample check - in[0]=" << (int)bo_in_map[0]
              << " out[0]=" << (int)bo_out_map[0] << "\n";

    stbi_write_png("output.png", width, height, 1, bo_out_map, width);
    std::cout << "Wrote output.png\n";

    std::cout << "Done.\n";
    return EXIT_SUCCESS;
}
