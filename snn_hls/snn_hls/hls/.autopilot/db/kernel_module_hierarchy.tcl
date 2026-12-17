set ModuleHierarchy {[{
"Name" : "imu_snn", "RefName" : "imu_snn","ID" : "0","Type" : "sequential",
"SubInsts" : [
	{"Name" : "grp_imu_snn_Pipeline_VITIS_LOOP_285_1_VITIS_LOOP_286_2_fu_182", "RefName" : "imu_snn_Pipeline_VITIS_LOOP_285_1_VITIS_LOOP_286_2","ID" : "1","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_285_1_VITIS_LOOP_286_2","RefName" : "VITIS_LOOP_285_1_VITIS_LOOP_286_2","ID" : "2","Type" : "pipeline"},]},
	{"Name" : "grp_delta_encode_fu_191", "RefName" : "delta_encode","ID" : "3","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_16_1","RefName" : "VITIS_LOOP_16_1","ID" : "4","Type" : "no",
		"SubInsts" : [
		{"Name" : "grp_delta_encode_Pipeline_VITIS_LOOP_21_2_fu_117", "RefName" : "delta_encode_Pipeline_VITIS_LOOP_21_2","ID" : "5","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_21_2","RefName" : "VITIS_LOOP_21_2","ID" : "6","Type" : "pipeline"},]},]},]},
	{"Name" : "grp_conv1_lif_maxpool_fu_217", "RefName" : "conv1_lif_maxpool","ID" : "7","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_52_1","RefName" : "VITIS_LOOP_52_1","ID" : "8","Type" : "no",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_55_2","RefName" : "VITIS_LOOP_55_2","ID" : "9","Type" : "no",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_59_3","RefName" : "VITIS_LOOP_59_3","ID" : "10","Type" : "no",
				"SubInsts" : [
				{"Name" : "grp_conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4_fu_317", "RefName" : "conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4","ID" : "11","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_63_4","RefName" : "VITIS_LOOP_63_4","ID" : "12","Type" : "pipeline"},]},]},]},]},]},
	{"Name" : "grp_conv2_lif_maxpool_fu_259", "RefName" : "conv2_lif_maxpool","ID" : "13","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_97_1","RefName" : "VITIS_LOOP_97_1","ID" : "14","Type" : "no",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_100_2","RefName" : "VITIS_LOOP_100_2","ID" : "15","Type" : "no",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_104_3","RefName" : "VITIS_LOOP_104_3","ID" : "16","Type" : "no",
				"SubInsts" : [
				{"Name" : "grp_conv2_lif_maxpool_Pipeline_VITIS_LOOP_108_4_fu_291", "RefName" : "conv2_lif_maxpool_Pipeline_VITIS_LOOP_108_4","ID" : "17","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_108_4","RefName" : "VITIS_LOOP_108_4","ID" : "18","Type" : "pipeline"},]},]},]},]},]},
	{"Name" : "grp_conv3_lif_fu_283", "RefName" : "conv3_lif","ID" : "19","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_142_1","RefName" : "VITIS_LOOP_142_1","ID" : "20","Type" : "no",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_145_2","RefName" : "VITIS_LOOP_145_2","ID" : "21","Type" : "no",
			"SubInsts" : [
			{"Name" : "grp_conv3_lif_Pipeline_VITIS_LOOP_148_3_fu_192", "RefName" : "conv3_lif_Pipeline_VITIS_LOOP_148_3","ID" : "22","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_148_3","RefName" : "VITIS_LOOP_148_3","ID" : "23","Type" : "pipeline"},]},]},]},]},
	{"Name" : "grp_gap_fc_lif_logits_argmax_fu_303", "RefName" : "gap_fc_lif_logits_argmax","ID" : "24","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_191_2_VITIS_LOOP_192_3_fu_895", "RefName" : "gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_191_2_VITIS_LOOP_192_3","ID" : "25","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_191_2_VITIS_LOOP_192_3","RefName" : "VITIS_LOOP_191_2_VITIS_LOOP_192_3","ID" : "26","Type" : "pipeline"},]},
		{"Name" : "grp_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_203_4_fu_965", "RefName" : "gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_203_4","ID" : "27","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_203_4","RefName" : "VITIS_LOOP_203_4","ID" : "28","Type" : "pipeline"},]},
		{"Name" : "grp_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_249_10_fu_1176", "RefName" : "gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_249_10","ID" : "29","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_249_10","RefName" : "VITIS_LOOP_249_10","ID" : "30","Type" : "pipeline"},]},],
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_212_5","RefName" : "VITIS_LOOP_212_5","ID" : "31","Type" : "no",
		"SubInsts" : [
		{"Name" : "grp_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_214_6_fu_1097", "RefName" : "gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_214_6","ID" : "32","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_214_6","RefName" : "VITIS_LOOP_214_6","ID" : "33","Type" : "pipeline"},]},
		{"Name" : "grp_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_221_7_fu_1170", "RefName" : "gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_221_7","ID" : "34","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_221_7","RefName" : "VITIS_LOOP_221_7","ID" : "35","Type" : "pipeline"},]},]},
		{"Name" : "VITIS_LOOP_236_8","RefName" : "VITIS_LOOP_236_8","ID" : "36","Type" : "no",
		"SubInsts" : [
		{"Name" : "grp_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_238_9_fu_1186", "RefName" : "gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_238_9","ID" : "37","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_238_9","RefName" : "VITIS_LOOP_238_9","ID" : "38","Type" : "pipeline"},]},]},]},]
}]}