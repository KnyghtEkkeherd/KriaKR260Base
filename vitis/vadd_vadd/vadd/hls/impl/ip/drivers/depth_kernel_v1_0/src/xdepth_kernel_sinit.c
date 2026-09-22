// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef __linux__

#include "xstatus.h"
#ifdef SDT
#include "xparameters.h"
#endif
#include "xdepth_kernel.h"

extern XDepth_kernel_Config XDepth_kernel_ConfigTable[];

#ifdef SDT
XDepth_kernel_Config *XDepth_kernel_LookupConfig(UINTPTR BaseAddress) {
	XDepth_kernel_Config *ConfigPtr = NULL;

	int Index;

	for (Index = (u32)0x0; XDepth_kernel_ConfigTable[Index].Name != NULL; Index++) {
		if (!BaseAddress || XDepth_kernel_ConfigTable[Index].Control_BaseAddress == BaseAddress) {
			ConfigPtr = &XDepth_kernel_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XDepth_kernel_Initialize(XDepth_kernel *InstancePtr, UINTPTR BaseAddress) {
	XDepth_kernel_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XDepth_kernel_LookupConfig(BaseAddress);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XDepth_kernel_CfgInitialize(InstancePtr, ConfigPtr);
}
#else
XDepth_kernel_Config *XDepth_kernel_LookupConfig(u16 DeviceId) {
	XDepth_kernel_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XDEPTH_KERNEL_NUM_INSTANCES; Index++) {
		if (XDepth_kernel_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XDepth_kernel_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XDepth_kernel_Initialize(XDepth_kernel *InstancePtr, u16 DeviceId) {
	XDepth_kernel_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XDepth_kernel_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XDepth_kernel_CfgInitialize(InstancePtr, ConfigPtr);
}
#endif

#endif

