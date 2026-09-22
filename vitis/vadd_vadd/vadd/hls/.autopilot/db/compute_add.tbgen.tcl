set moduleName compute_add
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set isPipelined_legacy 1
set pipeline_type loop_auto_rewind
set FunctionProtocol ap_ctrl_hs
set restart_counter_num 0
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set svuvm_can_support 1
set cdfgNum 8
set C_modelName {compute_add}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ size int 32 regular {fifo 0}  }
	{ size_c int 32 regular {fifo 1}  }
	{ inStream1 int 32 regular {fifo 0 volatile } {global 0}  }
	{ inStream2 int 32 regular {fifo 0 volatile } {global 0}  }
	{ outStream int 32 regular {fifo 1 volatile } {global 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "size", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "size_c", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "inStream1", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY", "extern" : 0} , 
 	{ "Name" : "inStream2", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY", "extern" : 0} , 
 	{ "Name" : "outStream", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY", "extern" : 0} ]}
# RTL Port declarations: 
set portNum 32
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ size_dout sc_in sc_lv 32 signal 0 } 
	{ size_empty_n sc_in sc_logic 1 signal 0 } 
	{ size_read sc_out sc_logic 1 signal 0 } 
	{ size_num_data_valid sc_in sc_lv 3 signal 0 } 
	{ size_fifo_cap sc_in sc_lv 3 signal 0 } 
	{ size_c_din sc_out sc_lv 32 signal 1 } 
	{ size_c_full_n sc_in sc_logic 1 signal 1 } 
	{ size_c_write sc_out sc_logic 1 signal 1 } 
	{ size_c_num_data_valid sc_in sc_lv 32 signal 1 } 
	{ size_c_fifo_cap sc_in sc_lv 32 signal 1 } 
	{ inStream1_dout sc_in sc_lv 32 signal 2 } 
	{ inStream1_empty_n sc_in sc_logic 1 signal 2 } 
	{ inStream1_read sc_out sc_logic 1 signal 2 } 
	{ inStream1_num_data_valid sc_in sc_lv 3 signal 2 } 
	{ inStream1_fifo_cap sc_in sc_lv 3 signal 2 } 
	{ inStream2_dout sc_in sc_lv 32 signal 3 } 
	{ inStream2_empty_n sc_in sc_logic 1 signal 3 } 
	{ inStream2_read sc_out sc_logic 1 signal 3 } 
	{ inStream2_num_data_valid sc_in sc_lv 3 signal 3 } 
	{ inStream2_fifo_cap sc_in sc_lv 3 signal 3 } 
	{ outStream_din sc_out sc_lv 32 signal 4 } 
	{ outStream_full_n sc_in sc_logic 1 signal 4 } 
	{ outStream_write sc_out sc_logic 1 signal 4 } 
	{ outStream_num_data_valid sc_in sc_lv 32 signal 4 } 
	{ outStream_fifo_cap sc_in sc_lv 32 signal 4 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "size_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "size", "role": "dout" }} , 
 	{ "name": "size_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "size", "role": "empty_n" }} , 
 	{ "name": "size_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "size", "role": "read" }} , 
 	{ "name": "size_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "size", "role": "num_data_valid" }} , 
 	{ "name": "size_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "size", "role": "fifo_cap" }} , 
 	{ "name": "size_c_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "size_c", "role": "din" }} , 
 	{ "name": "size_c_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "size_c", "role": "full_n" }} , 
 	{ "name": "size_c_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "size_c", "role": "write" }} , 
 	{ "name": "size_c_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "size_c", "role": "num_data_valid" }} , 
 	{ "name": "size_c_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "size_c", "role": "fifo_cap" }} , 
 	{ "name": "inStream1_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "inStream1", "role": "dout" }} , 
 	{ "name": "inStream1_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "inStream1", "role": "empty_n" }} , 
 	{ "name": "inStream1_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "inStream1", "role": "read" }} , 
 	{ "name": "inStream1_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "inStream1", "role": "num_data_valid" }} , 
 	{ "name": "inStream1_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "inStream1", "role": "fifo_cap" }} , 
 	{ "name": "inStream2_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "inStream2", "role": "dout" }} , 
 	{ "name": "inStream2_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "inStream2", "role": "empty_n" }} , 
 	{ "name": "inStream2_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "inStream2", "role": "read" }} , 
 	{ "name": "inStream2_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "inStream2", "role": "num_data_valid" }} , 
 	{ "name": "inStream2_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "inStream2", "role": "fifo_cap" }} , 
 	{ "name": "outStream_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "outStream", "role": "din" }} , 
 	{ "name": "outStream_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "outStream", "role": "full_n" }} , 
 	{ "name": "outStream_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "outStream", "role": "write" }} , 
 	{ "name": "outStream_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "outStream", "role": "num_data_valid" }} , 
 	{ "name": "outStream_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "outStream", "role": "fifo_cap" }}  ]}

set ArgLastReadFirstWriteLatency {
	compute_add {
		size {Type I LastRead 0 FirstWrite -1}
		size_c {Type O LastRead -1 FirstWrite 0}
		inStream1 {Type I LastRead 1 FirstWrite -1}
		inStream2 {Type I LastRead 1 FirstWrite -1}
		outStream {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "4098", "Max" : "4098"}
	, {"Name" : "Interval", "Min" : "4097", "Max" : "4097"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	size { ap_fifo {  { size_dout fifo_data_out 0 32 }  { size_empty_n fifo_status_empty 0 1 }  { size_read fifo_data_in 1 1 }  { size_num_data_valid fifo_update 0 3 }  { size_fifo_cap fifo_data 0 3 } } }
	size_c { ap_fifo {  { size_c_din fifo_data_out 1 32 }  { size_c_full_n fifo_status_empty 0 1 }  { size_c_write fifo_data_in 1 1 }  { size_c_num_data_valid fifo_update 0 32 }  { size_c_fifo_cap fifo_data 0 32 } } }
	inStream1 { ap_fifo {  { inStream1_dout fifo_data_out 0 32 }  { inStream1_empty_n fifo_status_empty 0 1 }  { inStream1_read fifo_data_in 1 1 }  { inStream1_num_data_valid fifo_update 0 3 }  { inStream1_fifo_cap fifo_data 0 3 } } }
	inStream2 { ap_fifo {  { inStream2_dout fifo_data_out 0 32 }  { inStream2_empty_n fifo_status_empty 0 1 }  { inStream2_read fifo_data_in 1 1 }  { inStream2_num_data_valid fifo_update 0 3 }  { inStream2_fifo_cap fifo_data 0 3 } } }
	outStream { ap_fifo {  { outStream_din fifo_data_out 1 32 }  { outStream_full_n fifo_status_empty 0 1 }  { outStream_write fifo_data_in 1 1 }  { outStream_num_data_valid fifo_update 0 32 }  { outStream_fifo_cap fifo_data 0 32 } } }
}
