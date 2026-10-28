#include "xtmrctr.h"

XTmrCtr_Config XTmrCtr_ConfigTable[] __attribute__ ((section (".drvcfg_sec"))) = {

	{
		"xlnx,axi-timer-2.0", /* compatible */
		0x80010000, /* reg */
		0x5f5dd18, /* clock-frequency */
		0x2000, /* interrupts */
		0x80000001 /* interrupt-parent */
	},
	{
		"xlnx,axi-timer-2.0", /* compatible */
		0x80030000, /* reg */
		0xbebba30, /* clock-frequency */
		0xffff, /* interrupts */
		0xffff /* interrupt-parent */
	},
	 {
		 NULL
	}
};