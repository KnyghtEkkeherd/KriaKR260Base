set SynModuleInfo {
  {SRCNAME depth_kernel_Pipeline_VITIS_LOOP_17_1 MODELNAME depth_kernel_Pipeline_VITIS_LOOP_17_1 RTLNAME depth_kernel_depth_kernel_Pipeline_VITIS_LOOP_17_1
    SUBMODULES {
      {MODELNAME depth_kernel_flow_control_loop_pipe_sequential_init RTLNAME depth_kernel_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME depth_kernel_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME depth_kernel MODELNAME depth_kernel RTLNAME depth_kernel IS_TOP 1
    SUBMODULES {
      {MODELNAME depth_kernel_mul_32s_32s_32_1_1 RTLNAME depth_kernel_mul_32s_32s_32_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME depth_kernel_gmem0_m_axi RTLNAME depth_kernel_gmem0_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME depth_kernel_gmem1_m_axi RTLNAME depth_kernel_gmem1_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME depth_kernel_control_s_axi RTLNAME depth_kernel_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
