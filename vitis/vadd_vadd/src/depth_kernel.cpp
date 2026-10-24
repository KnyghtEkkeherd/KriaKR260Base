// Dual-image placeholder: proves the two-camera acquisition -> PL -> readback
// path works, structured so a later stereo correspondence / optical-flow
// stage can be dropped in without re-plumbing the host/XRT interface. Each
// image is processed by its own DATAFLOW process on its own pair of m_axi
// bundles so neither image's reads/writes serialize behind the other's on a
// shared AXI channel. Kernel name stays "depth_kernel" even though the body
// is now a stereo pair - that's the eventual name once this does real depth
// computation instead of a placeholder invert.

static void process_image(
    const unsigned char *in_img,
    unsigned char       *out_img,
    int                  width,
    int                  height)
{
#pragma HLS INLINE off   // keep this a separate DATAFLOW process; do not let
                         // the inliner merge it back into one sequential loop
    int size = width * height;

    for (int i = 0; i < size; i++) {
#pragma HLS PIPELINE II=1
        unsigned char pixel = in_img[i];
        out_img[i] = 255 - pixel;   // placeholder op; swap for rectify/
                                    // feature-extract when stereo lands
    }
}

extern "C" void depth_kernel(
    const unsigned char *left_in,
    unsigned char       *left_out,
    const unsigned char *right_in,
    unsigned char       *right_out,
    int                  width,
    int                  height)
{
#pragma HLS INTERFACE m_axi     port=left_in   offset=slave bundle=gmem0
#pragma HLS INTERFACE m_axi     port=left_out  offset=slave bundle=gmem1
#pragma HLS INTERFACE m_axi     port=right_in  offset=slave bundle=gmem2
#pragma HLS INTERFACE m_axi     port=right_out offset=slave bundle=gmem3
#pragma HLS INTERFACE s_axilite port=left_in   bundle=control
#pragma HLS INTERFACE s_axilite port=left_out  bundle=control
#pragma HLS INTERFACE s_axilite port=right_in  bundle=control
#pragma HLS INTERFACE s_axilite port=right_out bundle=control
#pragma HLS INTERFACE s_axilite port=width     bundle=control
#pragma HLS INTERFACE s_axilite port=height    bundle=control
#pragma HLS INTERFACE s_axilite port=return    bundle=control

#pragma HLS DATAFLOW
    process_image(left_in,  left_out,  width, height);
    process_image(right_in, right_out, width, height);

    // EXTENSION POINT (not yet implemented):
    // stereo_match(left_in, right_in, disparity_out, width, height);
}