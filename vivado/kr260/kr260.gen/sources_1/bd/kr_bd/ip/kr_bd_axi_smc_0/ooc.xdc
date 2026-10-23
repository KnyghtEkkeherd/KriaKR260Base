# aclk {FREQ_HZ 199998000 CLK_DOMAIN kr_bd_clk_wiz_0_0_clk_out1 PHASE 0.0} aclk1 {FREQ_HZ 99999000 CLK_DOMAIN kr_bd_clk_wiz_0_0_clk_out1 PHASE 0.0}
# Clock Domain: kr_bd_clk_wiz_0_0_clk_out1
create_clock -name aclk -period 5.000 [get_ports aclk]
# Generated clocks
create_generated_clock -name aclk1 -source [get_ports aclk] -divide_by 2 [get_ports aclk1]
