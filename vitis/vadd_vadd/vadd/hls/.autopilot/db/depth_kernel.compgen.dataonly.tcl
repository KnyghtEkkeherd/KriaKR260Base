# This script segment is generated automatically by AutoPilot

set axilite_register_dict [dict create]
set port_control {
left_in { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 16
	offset_end 27
	direct_io 0
}
left_out { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 28
	offset_end 39
	direct_io 0
}
right_in { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 40
	offset_end 51
	direct_io 0
}
right_out { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 52
	offset_end 63
	direct_io 0
}
width { 
	dir I
	width 32
	depth 1
	mode ap_none
	offset 64
	offset_end 71
	direct_io 0
}
height { 
	dir I
	width 32
	depth 1
	mode ap_none
	offset 72
	offset_end 79
	direct_io 0
}
ap_start { }
ap_done { }
ap_ready { }
ap_continue { }
ap_idle { }
event_start { }
interrupt {
}
}
dict set axilite_register_dict control $port_control


