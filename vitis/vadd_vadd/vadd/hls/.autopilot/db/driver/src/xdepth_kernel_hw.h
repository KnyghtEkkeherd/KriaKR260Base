// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
// control
// 0x00 : Control signals
//        bit 0  - ap_start (Read/Write/COH)
//        bit 1  - ap_done (Read)
//        bit 2  - ap_idle (Read)
//        bit 3  - ap_ready (Read/COR)
//        bit 4  - ap_continue (Read/Write/SC)
//        bit 7  - auto_restart (Read/Write)
//        bit 9  - interrupt (Read)
//        others - reserved
// 0x04 : Global Interrupt Enable Register
//        bit 0  - Global Interrupt Enable (Read/Write)
//        others - reserved
// 0x08 : IP Interrupt Enable Register (Read/Write)
//        bit 0 - enable ap_done interrupt (Read/Write)
//        bit 1 - enable ap_ready interrupt (Read/Write)
//        others - reserved
// 0x0c : IP Interrupt Status Register (Read/TOW)
//        bit 0 - ap_done (Read/TOW)
//        bit 1 - ap_ready (Read/TOW)
//        others - reserved
// 0x10 : Data signal of left_in
//        bit 31~0 - left_in[31:0] (Read/Write)
// 0x14 : Data signal of left_in
//        bit 31~0 - left_in[63:32] (Read/Write)
// 0x18 : reserved
// 0x1c : Data signal of left_out
//        bit 31~0 - left_out[31:0] (Read/Write)
// 0x20 : Data signal of left_out
//        bit 31~0 - left_out[63:32] (Read/Write)
// 0x24 : reserved
// 0x28 : Data signal of right_in
//        bit 31~0 - right_in[31:0] (Read/Write)
// 0x2c : Data signal of right_in
//        bit 31~0 - right_in[63:32] (Read/Write)
// 0x30 : reserved
// 0x34 : Data signal of right_out
//        bit 31~0 - right_out[31:0] (Read/Write)
// 0x38 : Data signal of right_out
//        bit 31~0 - right_out[63:32] (Read/Write)
// 0x3c : reserved
// 0x40 : Data signal of width
//        bit 31~0 - width[31:0] (Read/Write)
// 0x44 : reserved
// 0x48 : Data signal of height
//        bit 31~0 - height[31:0] (Read/Write)
// 0x4c : reserved
// (SC = Self Clear, COR = Clear on Read, TOW = Toggle on Write, COH = Clear on Handshake)

#define XDEPTH_KERNEL_CONTROL_ADDR_AP_CTRL        0x00
#define XDEPTH_KERNEL_CONTROL_ADDR_GIE            0x04
#define XDEPTH_KERNEL_CONTROL_ADDR_IER            0x08
#define XDEPTH_KERNEL_CONTROL_ADDR_ISR            0x0c
#define XDEPTH_KERNEL_CONTROL_ADDR_LEFT_IN_DATA   0x10
#define XDEPTH_KERNEL_CONTROL_BITS_LEFT_IN_DATA   64
#define XDEPTH_KERNEL_CONTROL_ADDR_LEFT_OUT_DATA  0x1c
#define XDEPTH_KERNEL_CONTROL_BITS_LEFT_OUT_DATA  64
#define XDEPTH_KERNEL_CONTROL_ADDR_RIGHT_IN_DATA  0x28
#define XDEPTH_KERNEL_CONTROL_BITS_RIGHT_IN_DATA  64
#define XDEPTH_KERNEL_CONTROL_ADDR_RIGHT_OUT_DATA 0x34
#define XDEPTH_KERNEL_CONTROL_BITS_RIGHT_OUT_DATA 64
#define XDEPTH_KERNEL_CONTROL_ADDR_WIDTH_DATA     0x40
#define XDEPTH_KERNEL_CONTROL_BITS_WIDTH_DATA     32
#define XDEPTH_KERNEL_CONTROL_ADDR_HEIGHT_DATA    0x48
#define XDEPTH_KERNEL_CONTROL_BITS_HEIGHT_DATA    32

