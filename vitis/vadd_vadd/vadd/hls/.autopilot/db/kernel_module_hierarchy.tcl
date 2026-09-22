set ModuleHierarchy {[{
"Name" : "vadd", "RefName" : "vadd","ID" : "0","Type" : "dataflow",
"SubInsts" : [
	{"Name" : "entry_proc_U0", "RefName" : "entry_proc","ID" : "1","Type" : "sequential"},
	{"Name" : "read_input_U0", "RefName" : "read_input","ID" : "2","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "mem_rd","RefName" : "mem_rd","ID" : "3","Type" : "pipeline"},]},
	{"Name" : "read_input_1_U0", "RefName" : "read_input_1","ID" : "4","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "mem_rd","RefName" : "mem_rd","ID" : "5","Type" : "pipeline"},]},
	{"Name" : "compute_add_U0", "RefName" : "compute_add","ID" : "6","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "execute","RefName" : "execute","ID" : "7","Type" : "pipeline"},]},
	{"Name" : "write_result_U0", "RefName" : "write_result","ID" : "8","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_write_result_Pipeline_mem_wr_fu_77", "RefName" : "write_result_Pipeline_mem_wr","ID" : "9","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "mem_wr","RefName" : "mem_wr","ID" : "10","Type" : "pipeline"},]},]},]
}]}