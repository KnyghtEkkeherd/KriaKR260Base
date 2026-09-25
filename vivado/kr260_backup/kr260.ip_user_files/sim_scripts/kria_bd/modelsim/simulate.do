onbreak {quit -f}
onerror {quit -f}

vsim -voptargs="+acc"  -L xil_defaultlib -L xilinx_vip -L xpm -L axi_infrastructure_v1_1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L proc_sys_reset_v5_0_17 -L axi_datamover_v5_1_38 -L axi_sg_v4_1_21 -L axi_dma_v7_1_38 -L smartconnect_v1_0 -L axi_register_slice_v2_1_37 -L axi_lite_ipif_v3_1_0 -L axi_intc_v4_1_23 -L xlconcat_v2_1_7 -L xilinx_vip -L unisims_ver -L unimacro_ver -L secureip -lib xil_defaultlib xil_defaultlib.kria_bd xil_defaultlib.glbl

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {kria_bd.udo}

run 1000ns

quit -force
