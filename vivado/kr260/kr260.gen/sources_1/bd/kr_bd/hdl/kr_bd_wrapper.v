//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
//Date        : Sun Nov  1 21:44:14 2026
//Host        : cachyos-x8664 running 64-bit Ubuntu 22.04.5 LTS
//Command     : generate_target kr_bd_wrapper.bd
//Design      : kr_bd_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module kr_bd_wrapper
   (exp_cam_left_i,
    exp_cam_right_i,
    trig_cam_left_o,
    trig_cam_right_o,
    trig_cam_tof);
  input exp_cam_left_i;
  input exp_cam_right_i;
  output trig_cam_left_o;
  output trig_cam_right_o;
  output trig_cam_tof;

  wire exp_cam_left_i;
  wire exp_cam_right_i;
  wire trig_cam_left_o;
  wire trig_cam_right_o;
  wire trig_cam_tof;

  kr_bd kr_bd_i
       (.exp_cam_left_i(exp_cam_left_i),
        .exp_cam_right_i(exp_cam_right_i),
        .trig_cam_left_o(trig_cam_left_o),
        .trig_cam_right_o(trig_cam_right_o),
        .trig_cam_tof(trig_cam_tof));
endmodule
