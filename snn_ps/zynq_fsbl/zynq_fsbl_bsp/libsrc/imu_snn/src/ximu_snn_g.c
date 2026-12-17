#include "ximu_snn.h"

XImu_snn_Config XImu_snn_ConfigTable[] __attribute__ ((section (".drvcfg_sec"))) = {

	{
		"xlnx,imu-snn-1.0", /* compatible */
		0x40000000 /* reg */
	},
	 {
		 NULL
	}
};