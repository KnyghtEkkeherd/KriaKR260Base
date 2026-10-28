vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xilinx_vip
vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/axi_infrastructure_v1_1_0
vlib modelsim_lib/msim/axi_vip_v1_1_23
vlib modelsim_lib/msim/zynq_ultra_ps_e_vip_v1_0_23
vlib modelsim_lib/msim/xil_defaultlib
vlib modelsim_lib/msim/proc_sys_reset_v5_0_17
vlib modelsim_lib/msim/axi_lite_ipif_v3_1_0
vlib modelsim_lib/msim/axi_intc_v4_1_23
vlib modelsim_lib/msim/smartconnect_v1_0
vlib modelsim_lib/msim/axi_register_slice_v2_1_37
vlib modelsim_lib/msim/axi_timer_v2_0_38
vlib modelsim_lib/msim/xlconcat_v2_1_7
vlib modelsim_lib/msim/interrupt_control_v3_2_0
vlib modelsim_lib/msim/axi_gpio_v2_0_38

vmap xilinx_vip modelsim_lib/msim/xilinx_vip
vmap xpm modelsim_lib/msim/xpm
vmap axi_infrastructure_v1_1_0 modelsim_lib/msim/axi_infrastructure_v1_1_0
vmap axi_vip_v1_1_23 modelsim_lib/msim/axi_vip_v1_1_23
vmap zynq_ultra_ps_e_vip_v1_0_23 modelsim_lib/msim/zynq_ultra_ps_e_vip_v1_0_23
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib
vmap proc_sys_reset_v5_0_17 modelsim_lib/msim/proc_sys_reset_v5_0_17
vmap axi_lite_ipif_v3_1_0 modelsim_lib/msim/axi_lite_ipif_v3_1_0
vmap axi_intc_v4_1_23 modelsim_lib/msim/axi_intc_v4_1_23
vmap smartconnect_v1_0 modelsim_lib/msim/smartconnect_v1_0
vmap axi_register_slice_v2_1_37 modelsim_lib/msim/axi_register_slice_v2_1_37
vmap axi_timer_v2_0_38 modelsim_lib/msim/axi_timer_v2_0_38
vmap xlconcat_v2_1_7 modelsim_lib/msim/xlconcat_v2_1_7
vmap interrupt_control_v3_2_0 modelsim_lib/msim/interrupt_control_v3_2_0
vmap axi_gpio_v2_0_38 modelsim_lib/msim/axi_gpio_v2_0_38

vlog -work xilinx_vip -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L smartconnect_v1_0 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+/opt/Xilinx/2026.1/data/xilinx_vip/include" \
"/opt/Xilinx/2026.1/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"/opt/Xilinx/2026.1/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"/opt/Xilinx/2026.1/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"/opt/Xilinx/2026.1/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"/opt/Xilinx/2026.1/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"/opt/Xilinx/2026.1/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"/opt/Xilinx/2026.1/data/xilinx_vip/hdl/axi_vip_if.sv" \
"/opt/Xilinx/2026.1/data/xilinx_vip/hdl/clk_vip_if.sv" \
"/opt/Xilinx/2026.1/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L smartconnect_v1_0 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ec67/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/cec9/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ee6d" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/f0b6/hdl/verilog" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/00fe/hdl/verilog" "+incdir+../../../../../../../../opt/Xilinx/2026.1/data/rsb/busdef" "+incdir+/opt/Xilinx/2026.1/data/xilinx_vip/include" \
"/opt/Xilinx/2026.1/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"/opt/Xilinx/2026.1/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"/opt/Xilinx/2026.1/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -64 -93  \
"/opt/Xilinx/2026.1/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work axi_infrastructure_v1_1_0 -64 -incr -mfcu  "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ec67/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/cec9/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ee6d" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/f0b6/hdl/verilog" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/00fe/hdl/verilog" "+incdir+../../../../../../../../opt/Xilinx/2026.1/data/rsb/busdef" "+incdir+/opt/Xilinx/2026.1/data/xilinx_vip/include" \
"../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work axi_vip_v1_1_23 -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L smartconnect_v1_0 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ec67/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/cec9/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ee6d" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/f0b6/hdl/verilog" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/00fe/hdl/verilog" "+incdir+../../../../../../../../opt/Xilinx/2026.1/data/rsb/busdef" "+incdir+/opt/Xilinx/2026.1/data/xilinx_vip/include" \
"../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/4d28/hdl/axi_vip_v1_1_vl_rfs.sv" \

vlog -work zynq_ultra_ps_e_vip_v1_0_23 -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L smartconnect_v1_0 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ec67/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/cec9/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ee6d" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/f0b6/hdl/verilog" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/00fe/hdl/verilog" "+incdir+../../../../../../../../opt/Xilinx/2026.1/data/rsb/busdef" "+incdir+/opt/Xilinx/2026.1/data/xilinx_vip/include" \
"../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/cec9/hdl/zynq_ultra_ps_e_vip_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ec67/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/cec9/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ee6d" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/f0b6/hdl/verilog" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/00fe/hdl/verilog" "+incdir+../../../../../../../../opt/Xilinx/2026.1/data/rsb/busdef" "+incdir+/opt/Xilinx/2026.1/data/xilinx_vip/include" \
"../../../bd/kr_bd/ip/kr_bd_zynq_ultra_ps_e_0_0/sim/kr_bd_zynq_ultra_ps_e_0_0_vip_wrapper.v" \
"../../../bd/kr_bd/ip/kr_bd_clk_wiz_0_0/kr_bd_clk_wiz_0_0_clk_wiz.v" \
"../../../bd/kr_bd/ip/kr_bd_clk_wiz_0_0/kr_bd_clk_wiz_0_0.v" \

vcom -work proc_sys_reset_v5_0_17 -64 -93  \
"../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/9438/hdl/proc_sys_reset_v5_0_rfs.vhd" \

vcom -work xil_defaultlib -64 -93  \
"../../../bd/kr_bd/ip/kr_bd_proc_sys_reset_0_0/sim/kr_bd_proc_sys_reset_0_0.vhd" \
"../../../bd/kr_bd/ip/kr_bd_proc_sys_reset_1_0/sim/kr_bd_proc_sys_reset_1_0.vhd" \

vcom -work axi_lite_ipif_v3_1_0 -64 -93  \
"../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/de33/hdl/axi_lite_ipif_v3_1_rfs.vhd" \

vcom -work axi_intc_v4_1_23 -64 -93  \
"../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ca9d/hdl/axi_intc_v4_1_rfs.vhd" \

vcom -work xil_defaultlib -64 -93  \
"../../../bd/kr_bd/ip/kr_bd_axi_intc_0_0/sim/kr_bd_axi_intc_0_0.vhd" \

vlog -work smartconnect_v1_0 -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L smartconnect_v1_0 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ec67/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/cec9/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ee6d" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/f0b6/hdl/verilog" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/00fe/hdl/verilog" "+incdir+../../../../../../../../opt/Xilinx/2026.1/data/rsb/busdef" "+incdir+/opt/Xilinx/2026.1/data/xilinx_vip/include" \
"../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/f0b6/hdl/sc_util_v1_0_vl_rfs.sv" \

vcom -work smartconnect_v1_0 -64 -93  \
"../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/21d5/hdl/sc_ultralite_v1_0_rfs.vhd" \

vlog -work smartconnect_v1_0 -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L smartconnect_v1_0 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ec67/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/cec9/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ee6d" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/f0b6/hdl/verilog" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/00fe/hdl/verilog" "+incdir+../../../../../../../../opt/Xilinx/2026.1/data/rsb/busdef" "+incdir+/opt/Xilinx/2026.1/data/xilinx_vip/include" \
"../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/21d5/hdl/sc_ultralite_v1_0_rfs.sv" \

vlog -work xil_defaultlib -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L smartconnect_v1_0 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ec67/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/cec9/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ee6d" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/f0b6/hdl/verilog" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/00fe/hdl/verilog" "+incdir+../../../../../../../../opt/Xilinx/2026.1/data/rsb/busdef" "+incdir+/opt/Xilinx/2026.1/data/xilinx_vip/include" \
"../../../bd/kr_bd/ip/kr_bd_axi_smc_0/bd_0/ip/ip_0/sim/bd_21aa_sc_ul_0.sv" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ec67/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/cec9/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ee6d" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/f0b6/hdl/verilog" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/00fe/hdl/verilog" "+incdir+../../../../../../../../opt/Xilinx/2026.1/data/rsb/busdef" "+incdir+/opt/Xilinx/2026.1/data/xilinx_vip/include" \
"../../../bd/kr_bd/ip/kr_bd_axi_smc_0/bd_0/sim/bd_21aa.v" \

vlog -work smartconnect_v1_0 -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L smartconnect_v1_0 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ec67/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/cec9/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ee6d" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/f0b6/hdl/verilog" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/00fe/hdl/verilog" "+incdir+../../../../../../../../opt/Xilinx/2026.1/data/rsb/busdef" "+incdir+/opt/Xilinx/2026.1/data/xilinx_vip/include" \
"../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/3d9a/hdl/sc_mmu_v1_0_vl_rfs.sv" \
"../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/7785/hdl/sc_transaction_regulator_v1_0_vl_rfs.sv" \
"../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/3051/hdl/sc_si_converter_v1_0_vl_rfs.sv" \
"../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/00fe/hdl/sc_node_v1_0_vl_rfs.sv" \
"../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/0848/hdl/sc_switchboard_v1_0_vl_rfs.sv" \
"../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/852f/hdl/sc_axi2sc_v1_0_vl_rfs.sv" \
"../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/fca9/hdl/sc_sc2axi_v1_0_vl_rfs.sv" \
"../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/c7d2/hdl/sc_exit_v1_0_vl_rfs.sv" \

vlog -work axi_register_slice_v2_1_37 -64 -incr -mfcu  "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ec67/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/cec9/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ee6d" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/f0b6/hdl/verilog" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/00fe/hdl/verilog" "+incdir+../../../../../../../../opt/Xilinx/2026.1/data/rsb/busdef" "+incdir+/opt/Xilinx/2026.1/data/xilinx_vip/include" \
"../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/8c55/hdl/axi_register_slice_v2_1_rfs.v" \

vlog -work xil_defaultlib -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L smartconnect_v1_0 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ec67/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/cec9/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ee6d" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/f0b6/hdl/verilog" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/00fe/hdl/verilog" "+incdir+../../../../../../../../opt/Xilinx/2026.1/data/rsb/busdef" "+incdir+/opt/Xilinx/2026.1/data/xilinx_vip/include" \
"../../../bd/kr_bd/ip/kr_bd_axi_smc_0/sim/kr_bd_axi_smc_0.sv" \

vcom -work axi_timer_v2_0_38 -64 -93  \
"../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/c960/hdl/axi_timer_v2_0_rfs.vhd" \

vcom -work xil_defaultlib -64 -93  \
"../../../bd/kr_bd/ip/kr_bd_axi_timer_0_0/sim/kr_bd_axi_timer_0_0.vhd" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ec67/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/cec9/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ee6d" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/f0b6/hdl/verilog" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/00fe/hdl/verilog" "+incdir+../../../../../../../../opt/Xilinx/2026.1/data/rsb/busdef" "+incdir+/opt/Xilinx/2026.1/data/xilinx_vip/include" \
"../../../bd/kr_bd/sim/kr_bd.v" \

vlog -work xlconcat_v2_1_7 -64 -incr -mfcu  "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ec67/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/cec9/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ee6d" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/f0b6/hdl/verilog" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/00fe/hdl/verilog" "+incdir+../../../../../../../../opt/Xilinx/2026.1/data/rsb/busdef" "+incdir+/opt/Xilinx/2026.1/data/xilinx_vip/include" \
"../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/9c1a/hdl/xlconcat_v2_1_rfs.v" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ec67/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/cec9/hdl" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/ee6d" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/f0b6/hdl/verilog" "+incdir+../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/00fe/hdl/verilog" "+incdir+../../../../../../../../opt/Xilinx/2026.1/data/rsb/busdef" "+incdir+/opt/Xilinx/2026.1/data/xilinx_vip/include" \
"../../../bd/kr_bd/ip/kr_bd_xlconcat_0_0/sim/kr_bd_xlconcat_0_0.v" \

vcom -work interrupt_control_v3_2_0 -64 -93  \
"../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/e2ca/hdl/interrupt_control_v3_2_rfs.vhd" \

vcom -work axi_gpio_v2_0_38 -64 -93  \
"../../../../kr260.gen/sources_1/bd/kr_bd/ipshared/6ccd/hdl/axi_gpio_v2_0_rfs.vhd" \

vcom -work xil_defaultlib -64 -93  \
"../../../bd/kr_bd/ip/kr_bd_axi_gpio_0_0/sim/kr_bd_axi_gpio_0_0.vhd" \
"../../../bd/kr_bd/ip/kr_bd_axi_timer_1_0/sim/kr_bd_axi_timer_1_0.vhd" \

vlog -work xil_defaultlib \
"glbl.v"

