# This script segment is generated automatically by AutoPilot

if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_cnn_sparsemux_129_6_24_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {compactencoding_dontcare}
}


# clear list
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_begin
    cg_default_interface_gen_bundle_begin
    AESL_LIB_XILADAPTER::native_axis_begin
}

# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 174 \
    name conv3 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename conv3 \
    op interface \
    ports { conv3_address0 { O 10 vector } conv3_ce0 { O 1 bit } conv3_q0 { I 15 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'conv3'"
}
}


# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 110 \
    name gap \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap \
    op interface \
    ports { gap_i { I 24 vector } gap_o { O 24 vector } gap_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 111 \
    name gap_1 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_1 \
    op interface \
    ports { gap_1_i { I 24 vector } gap_1_o { O 24 vector } gap_1_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 112 \
    name gap_2 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_2 \
    op interface \
    ports { gap_2_i { I 24 vector } gap_2_o { O 24 vector } gap_2_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 113 \
    name gap_3 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_3 \
    op interface \
    ports { gap_3_i { I 24 vector } gap_3_o { O 24 vector } gap_3_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 114 \
    name gap_4 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_4 \
    op interface \
    ports { gap_4_i { I 24 vector } gap_4_o { O 24 vector } gap_4_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 115 \
    name gap_5 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_5 \
    op interface \
    ports { gap_5_i { I 24 vector } gap_5_o { O 24 vector } gap_5_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 116 \
    name gap_6 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_6 \
    op interface \
    ports { gap_6_i { I 24 vector } gap_6_o { O 24 vector } gap_6_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 117 \
    name gap_7 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_7 \
    op interface \
    ports { gap_7_i { I 24 vector } gap_7_o { O 24 vector } gap_7_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 118 \
    name gap_8 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_8 \
    op interface \
    ports { gap_8_i { I 24 vector } gap_8_o { O 24 vector } gap_8_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 119 \
    name gap_9 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_9 \
    op interface \
    ports { gap_9_i { I 24 vector } gap_9_o { O 24 vector } gap_9_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 120 \
    name gap_10 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_10 \
    op interface \
    ports { gap_10_i { I 24 vector } gap_10_o { O 24 vector } gap_10_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 121 \
    name gap_11 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_11 \
    op interface \
    ports { gap_11_i { I 24 vector } gap_11_o { O 24 vector } gap_11_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 122 \
    name gap_12 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_12 \
    op interface \
    ports { gap_12_i { I 24 vector } gap_12_o { O 24 vector } gap_12_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 123 \
    name gap_13 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_13 \
    op interface \
    ports { gap_13_i { I 24 vector } gap_13_o { O 24 vector } gap_13_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 124 \
    name gap_14 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_14 \
    op interface \
    ports { gap_14_i { I 24 vector } gap_14_o { O 24 vector } gap_14_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 125 \
    name gap_15 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_15 \
    op interface \
    ports { gap_15_i { I 24 vector } gap_15_o { O 24 vector } gap_15_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 126 \
    name gap_16 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_16 \
    op interface \
    ports { gap_16_i { I 24 vector } gap_16_o { O 24 vector } gap_16_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 127 \
    name gap_17 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_17 \
    op interface \
    ports { gap_17_i { I 24 vector } gap_17_o { O 24 vector } gap_17_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 128 \
    name gap_18 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_18 \
    op interface \
    ports { gap_18_i { I 24 vector } gap_18_o { O 24 vector } gap_18_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 129 \
    name gap_19 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_19 \
    op interface \
    ports { gap_19_i { I 24 vector } gap_19_o { O 24 vector } gap_19_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 130 \
    name gap_20 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_20 \
    op interface \
    ports { gap_20_i { I 24 vector } gap_20_o { O 24 vector } gap_20_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 131 \
    name gap_21 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_21 \
    op interface \
    ports { gap_21_i { I 24 vector } gap_21_o { O 24 vector } gap_21_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 132 \
    name gap_22 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_22 \
    op interface \
    ports { gap_22_i { I 24 vector } gap_22_o { O 24 vector } gap_22_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 133 \
    name gap_23 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_23 \
    op interface \
    ports { gap_23_i { I 24 vector } gap_23_o { O 24 vector } gap_23_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 134 \
    name gap_24 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_24 \
    op interface \
    ports { gap_24_i { I 24 vector } gap_24_o { O 24 vector } gap_24_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 135 \
    name gap_25 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_25 \
    op interface \
    ports { gap_25_i { I 24 vector } gap_25_o { O 24 vector } gap_25_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 136 \
    name gap_26 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_26 \
    op interface \
    ports { gap_26_i { I 24 vector } gap_26_o { O 24 vector } gap_26_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 137 \
    name gap_27 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_27 \
    op interface \
    ports { gap_27_i { I 24 vector } gap_27_o { O 24 vector } gap_27_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 138 \
    name gap_28 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_28 \
    op interface \
    ports { gap_28_i { I 24 vector } gap_28_o { O 24 vector } gap_28_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 139 \
    name gap_29 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_29 \
    op interface \
    ports { gap_29_i { I 24 vector } gap_29_o { O 24 vector } gap_29_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 140 \
    name gap_30 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_30 \
    op interface \
    ports { gap_30_i { I 24 vector } gap_30_o { O 24 vector } gap_30_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 141 \
    name gap_31 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_31 \
    op interface \
    ports { gap_31_i { I 24 vector } gap_31_o { O 24 vector } gap_31_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 142 \
    name gap_32 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_32 \
    op interface \
    ports { gap_32_i { I 24 vector } gap_32_o { O 24 vector } gap_32_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 143 \
    name gap_33 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_33 \
    op interface \
    ports { gap_33_i { I 24 vector } gap_33_o { O 24 vector } gap_33_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 144 \
    name gap_34 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_34 \
    op interface \
    ports { gap_34_i { I 24 vector } gap_34_o { O 24 vector } gap_34_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 145 \
    name gap_35 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_35 \
    op interface \
    ports { gap_35_i { I 24 vector } gap_35_o { O 24 vector } gap_35_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 146 \
    name gap_36 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_36 \
    op interface \
    ports { gap_36_i { I 24 vector } gap_36_o { O 24 vector } gap_36_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 147 \
    name gap_37 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_37 \
    op interface \
    ports { gap_37_i { I 24 vector } gap_37_o { O 24 vector } gap_37_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 148 \
    name gap_38 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_38 \
    op interface \
    ports { gap_38_i { I 24 vector } gap_38_o { O 24 vector } gap_38_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 149 \
    name gap_39 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_39 \
    op interface \
    ports { gap_39_i { I 24 vector } gap_39_o { O 24 vector } gap_39_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 150 \
    name gap_40 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_40 \
    op interface \
    ports { gap_40_i { I 24 vector } gap_40_o { O 24 vector } gap_40_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 151 \
    name gap_41 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_41 \
    op interface \
    ports { gap_41_i { I 24 vector } gap_41_o { O 24 vector } gap_41_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 152 \
    name gap_42 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_42 \
    op interface \
    ports { gap_42_i { I 24 vector } gap_42_o { O 24 vector } gap_42_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 153 \
    name gap_43 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_43 \
    op interface \
    ports { gap_43_i { I 24 vector } gap_43_o { O 24 vector } gap_43_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 154 \
    name gap_44 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_44 \
    op interface \
    ports { gap_44_i { I 24 vector } gap_44_o { O 24 vector } gap_44_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 155 \
    name gap_45 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_45 \
    op interface \
    ports { gap_45_i { I 24 vector } gap_45_o { O 24 vector } gap_45_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 156 \
    name gap_46 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_46 \
    op interface \
    ports { gap_46_i { I 24 vector } gap_46_o { O 24 vector } gap_46_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 157 \
    name gap_47 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_47 \
    op interface \
    ports { gap_47_i { I 24 vector } gap_47_o { O 24 vector } gap_47_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 158 \
    name gap_48 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_48 \
    op interface \
    ports { gap_48_i { I 24 vector } gap_48_o { O 24 vector } gap_48_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 159 \
    name gap_49 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_49 \
    op interface \
    ports { gap_49_i { I 24 vector } gap_49_o { O 24 vector } gap_49_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 160 \
    name gap_50 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_50 \
    op interface \
    ports { gap_50_i { I 24 vector } gap_50_o { O 24 vector } gap_50_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 161 \
    name gap_51 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_51 \
    op interface \
    ports { gap_51_i { I 24 vector } gap_51_o { O 24 vector } gap_51_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 162 \
    name gap_52 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_52 \
    op interface \
    ports { gap_52_i { I 24 vector } gap_52_o { O 24 vector } gap_52_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 163 \
    name gap_53 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_53 \
    op interface \
    ports { gap_53_i { I 24 vector } gap_53_o { O 24 vector } gap_53_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 164 \
    name gap_54 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_54 \
    op interface \
    ports { gap_54_i { I 24 vector } gap_54_o { O 24 vector } gap_54_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 165 \
    name gap_55 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_55 \
    op interface \
    ports { gap_55_i { I 24 vector } gap_55_o { O 24 vector } gap_55_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 166 \
    name gap_56 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_56 \
    op interface \
    ports { gap_56_i { I 24 vector } gap_56_o { O 24 vector } gap_56_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 167 \
    name gap_57 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_57 \
    op interface \
    ports { gap_57_i { I 24 vector } gap_57_o { O 24 vector } gap_57_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 168 \
    name gap_58 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_58 \
    op interface \
    ports { gap_58_i { I 24 vector } gap_58_o { O 24 vector } gap_58_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 169 \
    name gap_59 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_59 \
    op interface \
    ports { gap_59_i { I 24 vector } gap_59_o { O 24 vector } gap_59_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 170 \
    name gap_60 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_60 \
    op interface \
    ports { gap_60_i { I 24 vector } gap_60_o { O 24 vector } gap_60_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 171 \
    name gap_61 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_61 \
    op interface \
    ports { gap_61_i { I 24 vector } gap_61_o { O 24 vector } gap_61_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 172 \
    name gap_62 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_62 \
    op interface \
    ports { gap_62_i { I 24 vector } gap_62_o { O 24 vector } gap_62_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 173 \
    name gap_63 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_63 \
    op interface \
    ports { gap_63_i { I 24 vector } gap_63_o { O 24 vector } gap_63_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id -1 \
    name ap_ctrl \
    type ap_ctrl \
    reset_level 1 \
    sync_rst true \
    corename ap_ctrl \
    op interface \
    ports { ap_start { I 1 bit } ap_ready { O 1 bit } ap_done { O 1 bit } ap_idle { O 1 bit } } \
} "
}


# Adapter definition:
set PortName ap_clk
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_clock] == "cg_default_interface_gen_clock"} {
eval "cg_default_interface_gen_clock { \
    id -2 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_clk \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-113\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}


# Adapter definition:
set PortName ap_rst
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_reset] == "cg_default_interface_gen_reset"} {
eval "cg_default_interface_gen_reset { \
    id -3 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_rst \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-114\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}



# merge
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_end
    cg_default_interface_gen_bundle_end
    AESL_LIB_XILADAPTER::native_axis_end
}


# flow_control definition:
set InstName imu_cnn_flow_control_loop_pipe_sequential_init_U
set CompName imu_cnn_flow_control_loop_pipe_sequential_init
set name flow_control_loop_pipe_sequential_init
if {${::AESL::PGuard_autocg_gen} && ${::AESL::PGuard_autocg_ipmgen}} {
if {[info proc ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control] == "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control"} {
eval "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control { \
    name ${name} \
    prefix imu_cnn_ \
}"
} else {
puts "@W \[IMPL-107\] Cannot find ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control, check your platform lib"
}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $CompName BINDTYPE interface TYPE internal_upc_flow_control INSTNAME $InstName
}


