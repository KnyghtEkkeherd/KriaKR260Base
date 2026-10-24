set SynModuleInfo {
  {SRCNAME process_image_Pipeline_VITIS_LOOP_20_1 MODELNAME process_image_Pipeline_VITIS_LOOP_20_1 RTLNAME depth_kernel_process_image_Pipeline_VITIS_LOOP_20_1
    SUBMODULES {
      {MODELNAME depth_kernel_flow_control_loop_pipe_sequential_init RTLNAME depth_kernel_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME depth_kernel_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME process_image MODELNAME process_image RTLNAME depth_kernel_process_image
    SUBMODULES {
      {MODELNAME depth_kernel_mul_32s_32s_32_1_1 RTLNAME depth_kernel_mul_32s_32s_32_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME process_image.1_Pipeline_VITIS_LOOP_20_1 MODELNAME process_image_1_Pipeline_VITIS_LOOP_20_1 RTLNAME depth_kernel_process_image_1_Pipeline_VITIS_LOOP_20_1}
  {SRCNAME process_image.1 MODELNAME process_image_1 RTLNAME depth_kernel_process_image_1}
  {SRCNAME depth_kernel MODELNAME depth_kernel RTLNAME depth_kernel IS_TOP 1
    SUBMODULES {
      {MODELNAME depth_kernel_gmem0_m_axi RTLNAME depth_kernel_gmem0_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME depth_kernel_gmem1_m_axi RTLNAME depth_kernel_gmem1_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME depth_kernel_gmem2_m_axi RTLNAME depth_kernel_gmem2_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME depth_kernel_gmem3_m_axi RTLNAME depth_kernel_gmem3_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME depth_kernel_control_s_axi RTLNAME depth_kernel_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
