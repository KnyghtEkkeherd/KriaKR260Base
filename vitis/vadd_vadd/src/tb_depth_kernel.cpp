// C simulation testbench for depth_kernel (vitis-run --mode hls --csim).
//
// Loads a left/right test image pair, calls depth_kernel() directly as a
// plain function (no hardware/XRT involved - this runs natively on the host
// during HLS C simulation), checks every output pixel against the expected
// placeholder-invert value, and writes the results back out as PNGs for a
// visual sanity check.
//
// EXTENSION POINT: once depth_kernel grows a real stereo/disparity output,
// add a third expected-value check and output image here rather than
// restructuring the load/call/verify/write flow above.

#include <cstdio>
#include <cstdlib>
#include <string>
#include <vector>

#define STB_IMAGE_IMPLEMENTATION
#include "stb_image.h"
#define STB_IMAGE_WRITE_IMPLEMENTATION
#include "stb_image_write.h"

extern "C" void depth_kernel(
    const unsigned char *left_in,
    unsigned char       *left_out,
    const unsigned char *right_in,
    unsigned char       *right_out,
    int                  width,
    int                  height);

namespace {

// Vitis HLS C-sim runs the compiled testbench from a nested build directory
// (observed 4 levels below the component root, e.g.
// vadd/hls/<solution>/csim/...), while running this testbench directly
// (e.g. a local sanity build) runs from the component root itself. Rather
// than hardcode either depth, try both so this doesn't silently break if
// Vitis's internal build layout changes between versions.
unsigned char *load_test_image(const char *filename, int *w, int *h, int *c) {
    const char *prefixes[] = {"./data/", "../../../../data/"};
    for (const char *prefix : prefixes) {
        std::string path = std::string(prefix) + filename;
        unsigned char *data = stbi_load(path.c_str(), w, h, c, 1);
        if (data) {
            std::printf("Loaded %s\n", path.c_str());
            return data;
        }
    }
    return nullptr;
}

// Checks one image's output against the expected placeholder invert
// (255 - input), per pixel. Returns the number of mismatches found.
int check_invert(
    const unsigned char *in_img,
    const unsigned char *out_img,
    int                  size,
    const char          *label)
{
    int mismatches = 0;
    for (int i = 0; i < size; i++) {
        unsigned char expected = 255 - in_img[i];
        if (out_img[i] != expected) {
            if (mismatches < 10) {
                std::printf(
                    "  [%s] mismatch at pixel %d: expected %d, got %d\n",
                    label, i, expected, out_img[i]);
            }
            mismatches++;
        }
    }
    return mismatches;
}

}  // namespace

int main() {
    int left_w, left_h, left_c;
    unsigned char *left_in = load_test_image("left_test.png", &left_w, &left_h, &left_c);
    if (!left_in) {
        std::fprintf(stderr, "ERROR: could not find left_test.png (tried ./data/ and ../../../../data/)\n");
        return EXIT_FAILURE;
    }

    int right_w, right_h, right_c;
    unsigned char *right_in = load_test_image("right_test.png", &right_w, &right_h, &right_c);
    if (!right_in) {
        std::fprintf(stderr, "ERROR: could not find right_test.png (tried ./data/ and ../../../../data/)\n");
        stbi_image_free(left_in);
        return EXIT_FAILURE;
    }

    if (left_w != right_w || left_h != right_h) {
        std::fprintf(
            stderr, "ERROR: left/right dimensions differ (%dx%d vs %dx%d)\n",
            left_w, left_h, right_w, right_h);
        stbi_image_free(left_in);
        stbi_image_free(right_in);
        return EXIT_FAILURE;
    }

    int width = left_w, height = left_h;
    int size = width * height;
    std::printf("Loaded left/right test images: %dx%d\n", width, height);

    std::vector<unsigned char> left_out(size);
    std::vector<unsigned char> right_out(size);

    std::printf("Calling depth_kernel()...\n");
    depth_kernel(left_in, left_out.data(), right_in, right_out.data(), width, height);

    int left_mismatches = check_invert(left_in, left_out.data(), size, "left");
    int right_mismatches = check_invert(right_in, right_out.data(), size, "right");

    stbi_write_png("left_output_sim.png", width, height, 1, left_out.data(), width);
    stbi_write_png("right_output_sim.png", width, height, 1, right_out.data(), width);
    std::printf("Wrote left_output_sim.png, right_output_sim.png\n");

    stbi_image_free(left_in);
    stbi_image_free(right_in);

    int total_mismatches = left_mismatches + right_mismatches;
    if (total_mismatches == 0) {
        std::printf("PASS: all %d pixels correct in both images\n", size);
        return EXIT_SUCCESS;
    }

    std::printf(
        "FAIL: %d mismatches (left=%d, right=%d)\n",
        total_mismatches, left_mismatches, right_mismatches);
    return EXIT_FAILURE;
}
