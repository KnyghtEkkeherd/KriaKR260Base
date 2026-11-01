# PMOD2
set_property PACKAGE_PIN J11         [get_ports trig_cam_tof]

# PMOD1
set_property PACKAGE_PIN H12      [get_ports trig_cam_left_o] 
set_property PACKAGE_PIN D10      [get_ports trig_cam_right_o]
set_property PACKAGE_PIN E10      [get_ports exp_cam_left_i]
set_property PACKAGE_PIN C11      [get_ports exp_cam_right_i]

set_property IOSTANDARD  LVCMOS33 [get_ports {trig_cam_left_o trig_cam_right_o trig_cam_tof exp_cam_left_i exp_cam_right_i}]
set_property PULLUP      TRUE     [get_ports {exp_cam_left_i exp_cam_right_i}]
set_false_path -from [get_ports {exp_cam_left_i exp_cam_right_i}]
set_false_path -to [get_ports {trig_cam_left_o trig_cam_right_o trig_cam_tof}]
