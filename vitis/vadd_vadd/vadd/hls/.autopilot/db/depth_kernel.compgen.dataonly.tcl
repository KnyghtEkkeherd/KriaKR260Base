# This script segment is generated automatically by AutoPilot

set axilite_register_dict [dict create]
set port_control {
in_img { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 16
	offset_end 27
	direct_io 0
}
out_img { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 28
	offset_end 39
	direct_io 0
}
width { 
	dir I
	width 32
	depth 1
	mode ap_none
	offset 40
	offset_end 47
	direct_io 0
}
height { 
	dir I
	width 32
	depth 1
	mode ap_none
	offset 48
	offset_end 55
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


