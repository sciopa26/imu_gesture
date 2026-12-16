#include "ximu_cnn.h"

XImu_cnn_Config XImu_cnn_ConfigTable[] __attribute__ ((section (".drvcfg_sec"))) = {

	{
		"xlnx,imu-cnn-1.0", /* compatible */
		0x40000000 /* reg */
	},
	 {
		 NULL
	}
};