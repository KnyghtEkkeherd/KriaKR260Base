// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef XDEPTH_KERNEL_H
#define XDEPTH_KERNEL_H

#ifdef __cplusplus
extern "C" {
#endif

/***************************** Include Files *********************************/
#ifndef __linux__
#include "xil_types.h"
#include "xil_assert.h"
#include "xstatus.h"
#include "xil_io.h"
#else
#include <stdint.h>
#include <assert.h>
#include <dirent.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>
#include <stddef.h>
#endif
#include "xdepth_kernel_hw.h"

/**************************** Type Definitions ******************************/
#ifdef __linux__
typedef uint8_t u8;
typedef uint16_t u16;
typedef uint32_t u32;
typedef uint64_t u64;
#else
typedef struct {
#ifdef SDT
    char *Name;
#else
    u16 DeviceId;
#endif
    u64 Control_BaseAddress;
} XDepth_kernel_Config;
#endif

typedef struct {
    u64 Control_BaseAddress;
    u32 IsReady;
} XDepth_kernel;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XDepth_kernel_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XDepth_kernel_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XDepth_kernel_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XDepth_kernel_ReadReg(BaseAddress, RegOffset) \
    *(volatile u32*)((BaseAddress) + (RegOffset))

#define Xil_AssertVoid(expr)    assert(expr)
#define Xil_AssertNonvoid(expr) assert(expr)

#define XST_SUCCESS             0
#define XST_DEVICE_NOT_FOUND    2
#define XST_OPEN_DEVICE_FAILED  3
#define XIL_COMPONENT_IS_READY  1
#endif

/************************** Function Prototypes *****************************/
#ifndef __linux__
#ifdef SDT
int XDepth_kernel_Initialize(XDepth_kernel *InstancePtr, UINTPTR BaseAddress);
XDepth_kernel_Config* XDepth_kernel_LookupConfig(UINTPTR BaseAddress);
#else
int XDepth_kernel_Initialize(XDepth_kernel *InstancePtr, u16 DeviceId);
XDepth_kernel_Config* XDepth_kernel_LookupConfig(u16 DeviceId);
#endif
int XDepth_kernel_CfgInitialize(XDepth_kernel *InstancePtr, XDepth_kernel_Config *ConfigPtr);
#else
int XDepth_kernel_Initialize(XDepth_kernel *InstancePtr, const char* InstanceName);
int XDepth_kernel_Release(XDepth_kernel *InstancePtr);
#endif

void XDepth_kernel_Start(XDepth_kernel *InstancePtr);
u32 XDepth_kernel_IsDone(XDepth_kernel *InstancePtr);
u32 XDepth_kernel_IsIdle(XDepth_kernel *InstancePtr);
u32 XDepth_kernel_IsReady(XDepth_kernel *InstancePtr);
void XDepth_kernel_Continue(XDepth_kernel *InstancePtr);
void XDepth_kernel_EnableAutoRestart(XDepth_kernel *InstancePtr);
void XDepth_kernel_DisableAutoRestart(XDepth_kernel *InstancePtr);

void XDepth_kernel_Set_left_in(XDepth_kernel *InstancePtr, u64 Data);
u64 XDepth_kernel_Get_left_in(XDepth_kernel *InstancePtr);
void XDepth_kernel_Set_left_out(XDepth_kernel *InstancePtr, u64 Data);
u64 XDepth_kernel_Get_left_out(XDepth_kernel *InstancePtr);
void XDepth_kernel_Set_right_in(XDepth_kernel *InstancePtr, u64 Data);
u64 XDepth_kernel_Get_right_in(XDepth_kernel *InstancePtr);
void XDepth_kernel_Set_right_out(XDepth_kernel *InstancePtr, u64 Data);
u64 XDepth_kernel_Get_right_out(XDepth_kernel *InstancePtr);
void XDepth_kernel_Set_width(XDepth_kernel *InstancePtr, u32 Data);
u32 XDepth_kernel_Get_width(XDepth_kernel *InstancePtr);
void XDepth_kernel_Set_height(XDepth_kernel *InstancePtr, u32 Data);
u32 XDepth_kernel_Get_height(XDepth_kernel *InstancePtr);

void XDepth_kernel_InterruptGlobalEnable(XDepth_kernel *InstancePtr);
void XDepth_kernel_InterruptGlobalDisable(XDepth_kernel *InstancePtr);
void XDepth_kernel_InterruptEnable(XDepth_kernel *InstancePtr, u32 Mask);
void XDepth_kernel_InterruptDisable(XDepth_kernel *InstancePtr, u32 Mask);
void XDepth_kernel_InterruptClear(XDepth_kernel *InstancePtr, u32 Mask);
u32 XDepth_kernel_InterruptGetEnabled(XDepth_kernel *InstancePtr);
u32 XDepth_kernel_InterruptGetStatus(XDepth_kernel *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
