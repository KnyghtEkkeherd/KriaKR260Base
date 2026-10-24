set ModuleHierarchy {[{
"Name" : "depth_kernel", "RefName" : "depth_kernel","ID" : "0","Type" : "dataflow",
"SubInsts" : [
	{"Name" : "process_image_U0", "RefName" : "process_image","ID" : "1","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_process_image_Pipeline_VITIS_LOOP_20_1_fu_89", "RefName" : "process_image_Pipeline_VITIS_LOOP_20_1","ID" : "2","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_20_1","RefName" : "VITIS_LOOP_20_1","ID" : "3","Type" : "pipeline"},]},]},
	{"Name" : "process_image_1_U0", "RefName" : "process_image_1","ID" : "4","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_process_image_1_Pipeline_VITIS_LOOP_20_1_fu_89", "RefName" : "process_image_1_Pipeline_VITIS_LOOP_20_1","ID" : "5","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_20_1","RefName" : "VITIS_LOOP_20_1","ID" : "6","Type" : "pipeline"},]},]},]
}]}