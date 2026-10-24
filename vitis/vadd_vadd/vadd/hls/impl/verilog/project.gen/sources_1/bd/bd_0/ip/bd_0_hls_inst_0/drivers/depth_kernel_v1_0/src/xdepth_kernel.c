// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
/***************************** Include Files *********************************/
#include "xdepth_kernel.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XDepth_kernel_CfgInitialize(XDepth_kernel *InstancePtr, XDepth_kernel_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Control_BaseAddress = ConfigPtr->Control_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XDepth_kernel_Start(XDepth_kernel *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XDepth_kernel_ReadReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_AP_CTRL) & 0x80;
    XDepth_kernel_WriteReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XDepth_kernel_IsDone(XDepth_kernel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XDepth_kernel_ReadReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XDepth_kernel_IsIdle(XDepth_kernel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XDepth_kernel_ReadReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XDepth_kernel_IsReady(XDepth_kernel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XDepth_kernel_ReadReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XDepth_kernel_Continue(XDepth_kernel *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XDepth_kernel_ReadReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_AP_CTRL) & 0x80;
    XDepth_kernel_WriteReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_AP_CTRL, Data | 0x10);
}

void XDepth_kernel_EnableAutoRestart(XDepth_kernel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XDepth_kernel_WriteReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_AP_CTRL, 0x80);
}

void XDepth_kernel_DisableAutoRestart(XDepth_kernel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XDepth_kernel_WriteReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_AP_CTRL, 0);
}

void XDepth_kernel_Set_left_in(XDepth_kernel *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XDepth_kernel_WriteReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_LEFT_IN_DATA, (u32)(Data));
    XDepth_kernel_WriteReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_LEFT_IN_DATA + 4, (u32)(Data >> 32));
}

u64 XDepth_kernel_Get_left_in(XDepth_kernel *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XDepth_kernel_ReadReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_LEFT_IN_DATA);
    Data += (u64)XDepth_kernel_ReadReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_LEFT_IN_DATA + 4) << 32;
    return Data;
}

void XDepth_kernel_Set_left_out(XDepth_kernel *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XDepth_kernel_WriteReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_LEFT_OUT_DATA, (u32)(Data));
    XDepth_kernel_WriteReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_LEFT_OUT_DATA + 4, (u32)(Data >> 32));
}

u64 XDepth_kernel_Get_left_out(XDepth_kernel *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XDepth_kernel_ReadReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_LEFT_OUT_DATA);
    Data += (u64)XDepth_kernel_ReadReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_LEFT_OUT_DATA + 4) << 32;
    return Data;
}

void XDepth_kernel_Set_right_in(XDepth_kernel *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XDepth_kernel_WriteReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_RIGHT_IN_DATA, (u32)(Data));
    XDepth_kernel_WriteReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_RIGHT_IN_DATA + 4, (u32)(Data >> 32));
}

u64 XDepth_kernel_Get_right_in(XDepth_kernel *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XDepth_kernel_ReadReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_RIGHT_IN_DATA);
    Data += (u64)XDepth_kernel_ReadReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_RIGHT_IN_DATA + 4) << 32;
    return Data;
}

void XDepth_kernel_Set_right_out(XDepth_kernel *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XDepth_kernel_WriteReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_RIGHT_OUT_DATA, (u32)(Data));
    XDepth_kernel_WriteReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_RIGHT_OUT_DATA + 4, (u32)(Data >> 32));
}

u64 XDepth_kernel_Get_right_out(XDepth_kernel *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XDepth_kernel_ReadReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_RIGHT_OUT_DATA);
    Data += (u64)XDepth_kernel_ReadReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_RIGHT_OUT_DATA + 4) << 32;
    return Data;
}

void XDepth_kernel_Set_width(XDepth_kernel *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XDepth_kernel_WriteReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_WIDTH_DATA, Data);
}

u32 XDepth_kernel_Get_width(XDepth_kernel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XDepth_kernel_ReadReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_WIDTH_DATA);
    return Data;
}

void XDepth_kernel_Set_height(XDepth_kernel *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XDepth_kernel_WriteReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_HEIGHT_DATA, Data);
}

u32 XDepth_kernel_Get_height(XDepth_kernel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XDepth_kernel_ReadReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_HEIGHT_DATA);
    return Data;
}

void XDepth_kernel_InterruptGlobalEnable(XDepth_kernel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XDepth_kernel_WriteReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_GIE, 1);
}

void XDepth_kernel_InterruptGlobalDisable(XDepth_kernel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XDepth_kernel_WriteReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_GIE, 0);
}

void XDepth_kernel_InterruptEnable(XDepth_kernel *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XDepth_kernel_ReadReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_IER);
    XDepth_kernel_WriteReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_IER, Register | Mask);
}

void XDepth_kernel_InterruptDisable(XDepth_kernel *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XDepth_kernel_ReadReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_IER);
    XDepth_kernel_WriteReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_IER, Register & (~Mask));
}

void XDepth_kernel_InterruptClear(XDepth_kernel *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XDepth_kernel_WriteReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_ISR, Mask);
}

u32 XDepth_kernel_InterruptGetEnabled(XDepth_kernel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XDepth_kernel_ReadReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_IER);
}

u32 XDepth_kernel_InterruptGetStatus(XDepth_kernel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XDepth_kernel_ReadReg(InstancePtr->Control_BaseAddress, XDEPTH_KERNEL_CONTROL_ADDR_ISR);
}

