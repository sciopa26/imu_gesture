set ModuleHierarchy {[{
"Name" : "imu_cnn", "RefName" : "imu_cnn","ID" : "0","Type" : "sequential",
"SubInsts" : [
	{"Name" : "grp_imu_cnn_Pipeline_VITIS_LOOP_216_1_VITIS_LOOP_217_2_fu_166", "RefName" : "imu_cnn_Pipeline_VITIS_LOOP_216_1_VITIS_LOOP_217_2","ID" : "1","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_216_1_VITIS_LOOP_217_2","RefName" : "VITIS_LOOP_216_1_VITIS_LOOP_217_2","ID" : "2","Type" : "pipeline"},]},
	{"Name" : "grp_conv1_relu_maxpool_fu_183", "RefName" : "conv1_relu_maxpool","ID" : "3","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_26_1_VITIS_LOOP_27_2_VITIS_LOOP_31_3_VITIS_LOOP_35_4","RefName" : "VITIS_LOOP_26_1_VITIS_LOOP_27_2_VITIS_LOOP_31_3_VITIS_LOOP_35_4","ID" : "4","Type" : "pipeline"},]},
	{"Name" : "grp_conv2_relu_maxpool_fu_215", "RefName" : "conv2_relu_maxpool","ID" : "5","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_64_1_VITIS_LOOP_65_2_VITIS_LOOP_69_3_VITIS_LOOP_73_4","RefName" : "VITIS_LOOP_64_1_VITIS_LOOP_65_2_VITIS_LOOP_69_3_VITIS_LOOP_73_4","ID" : "6","Type" : "pipeline"},]},
	{"Name" : "grp_conv3_relu_fu_239", "RefName" : "conv3_relu","ID" : "7","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_102_1_VITIS_LOOP_103_2_VITIS_LOOP_106_3","RefName" : "VITIS_LOOP_102_1_VITIS_LOOP_103_2_VITIS_LOOP_106_3","ID" : "8","Type" : "pipeline"},]},
	{"Name" : "grp_gap_fc_logits_argmax_fu_259", "RefName" : "gap_fc_logits_argmax","ID" : "9","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_139_2_VITIS_LOOP_140_3_fu_533", "RefName" : "gap_fc_logits_argmax_Pipeline_VITIS_LOOP_139_2_VITIS_LOOP_140_3","ID" : "10","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_139_2_VITIS_LOOP_140_3","RefName" : "VITIS_LOOP_139_2_VITIS_LOOP_140_3","ID" : "11","Type" : "pipeline"},]},
		{"Name" : "grp_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_147_4_fu_603", "RefName" : "gap_fc_logits_argmax_Pipeline_VITIS_LOOP_147_4","ID" : "12","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_147_4","RefName" : "VITIS_LOOP_147_4","ID" : "13","Type" : "pipeline"},]},
		{"Name" : "grp_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_156_5_VITIS_LOOP_158_6_fu_671", "RefName" : "gap_fc_logits_argmax_Pipeline_VITIS_LOOP_156_5_VITIS_LOOP_158_6","ID" : "14","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_156_5_VITIS_LOOP_158_6","RefName" : "VITIS_LOOP_156_5_VITIS_LOOP_158_6","ID" : "15","Type" : "pipeline"},]},
		{"Name" : "grp_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_182_9_fu_816", "RefName" : "gap_fc_logits_argmax_Pipeline_VITIS_LOOP_182_9","ID" : "16","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_182_9","RefName" : "VITIS_LOOP_182_9","ID" : "17","Type" : "pipeline"},]},],
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_169_7","RefName" : "VITIS_LOOP_169_7","ID" : "18","Type" : "no",
		"SubInsts" : [
		{"Name" : "grp_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_171_8_fu_775", "RefName" : "gap_fc_logits_argmax_Pipeline_VITIS_LOOP_171_8","ID" : "19","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_171_8","RefName" : "VITIS_LOOP_171_8","ID" : "20","Type" : "pipeline"},]},]},]},]
}]}