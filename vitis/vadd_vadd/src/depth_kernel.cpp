extern "C" void depth_kernel(
    const unsigned char *in_img,
    unsigned char       *out_img,
    int                  width,
    int                  height)
{
#pragma HLS INTERFACE m_axi     port=in_img  offset=slave bundle=gmem0
#pragma HLS INTERFACE m_axi     port=out_img offset=slave bundle=gmem1
#pragma HLS INTERFACE s_axilite port=in_img  bundle=control
#pragma HLS INTERFACE s_axilite port=out_img bundle=control
#pragma HLS INTERFACE s_axilite port=width   bundle=control
#pragma HLS INTERFACE s_axilite port=height  bundle=control
#pragma HLS INTERFACE s_axilite port=return  bundle=control

    int size = width * height;

    for (int i = 0; i < size; i++) {
#pragma HLS PIPELINE II=1
        unsigned char pixel = in_img[i];
        out_img[i] = 255 - pixel;
    }
}