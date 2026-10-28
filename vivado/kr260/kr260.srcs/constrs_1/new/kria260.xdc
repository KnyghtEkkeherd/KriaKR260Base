# PMOD2
set_property PACKAGE_PIN J11      [get_ports trig_cam_left_o]     ;# J18 pin 1
set_property PACKAGE_PIN H11      [get_ports trig_cam_right_o]    ;# J18 pin 2
set_property IOSTANDARD  LVCMOS33 [get_ports {trig_cam_left_o trig_cam_right_o}]

set_property PACKAGE_PIN J10      [get_ports exp_cam_left_i]      ;# J18 pin 3
set_property PACKAGE_PIN G10      [get_ports exp_cam_right_i]     ;# J18 pin 4
set_property IOSTANDARD  LVCMOS33 [get_ports {exp_cam_left_i exp_cam_right_i}]
set_property PULLUP      TRUE     [get_ports {exp_cam_left_i exp_cam_right_i}]
set_false_path -from [get_ports {exp_cam_left_i exp_cam_right_i}]
