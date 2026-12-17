# This script segment is generated automatically by AutoPilot

if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_snn_sparsemux_129_6_8_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {compactencoding_dontcare}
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
    id 234 \
    name conv3 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename conv3 \
    op interface \
    ports { conv3_address0 { O 10 vector } conv3_ce0 { O 1 bit } conv3_q0 { I 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'conv3'"
}
}


# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 170 \
    name spk_sum_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_load_out \
    op interface \
    ports { spk_sum_load_out { O 8 vector } spk_sum_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 171 \
    name spk_sum_1_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_1_load_out \
    op interface \
    ports { spk_sum_1_load_out { O 8 vector } spk_sum_1_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 172 \
    name spk_sum_2_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_2_load_out \
    op interface \
    ports { spk_sum_2_load_out { O 8 vector } spk_sum_2_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 173 \
    name spk_sum_3_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_3_load_out \
    op interface \
    ports { spk_sum_3_load_out { O 8 vector } spk_sum_3_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 174 \
    name spk_sum_4_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_4_load_out \
    op interface \
    ports { spk_sum_4_load_out { O 8 vector } spk_sum_4_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 175 \
    name spk_sum_5_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_5_load_out \
    op interface \
    ports { spk_sum_5_load_out { O 8 vector } spk_sum_5_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 176 \
    name spk_sum_6_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_6_load_out \
    op interface \
    ports { spk_sum_6_load_out { O 8 vector } spk_sum_6_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 177 \
    name spk_sum_7_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_7_load_out \
    op interface \
    ports { spk_sum_7_load_out { O 8 vector } spk_sum_7_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 178 \
    name spk_sum_8_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_8_load_out \
    op interface \
    ports { spk_sum_8_load_out { O 8 vector } spk_sum_8_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 179 \
    name spk_sum_9_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_9_load_out \
    op interface \
    ports { spk_sum_9_load_out { O 8 vector } spk_sum_9_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 180 \
    name spk_sum_10_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_10_load_out \
    op interface \
    ports { spk_sum_10_load_out { O 8 vector } spk_sum_10_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 181 \
    name spk_sum_11_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_11_load_out \
    op interface \
    ports { spk_sum_11_load_out { O 8 vector } spk_sum_11_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 182 \
    name spk_sum_12_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_12_load_out \
    op interface \
    ports { spk_sum_12_load_out { O 8 vector } spk_sum_12_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 183 \
    name spk_sum_13_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_13_load_out \
    op interface \
    ports { spk_sum_13_load_out { O 8 vector } spk_sum_13_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 184 \
    name spk_sum_14_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_14_load_out \
    op interface \
    ports { spk_sum_14_load_out { O 8 vector } spk_sum_14_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 185 \
    name spk_sum_15_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_15_load_out \
    op interface \
    ports { spk_sum_15_load_out { O 8 vector } spk_sum_15_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 186 \
    name spk_sum_16_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_16_load_out \
    op interface \
    ports { spk_sum_16_load_out { O 8 vector } spk_sum_16_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 187 \
    name spk_sum_17_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_17_load_out \
    op interface \
    ports { spk_sum_17_load_out { O 8 vector } spk_sum_17_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 188 \
    name spk_sum_18_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_18_load_out \
    op interface \
    ports { spk_sum_18_load_out { O 8 vector } spk_sum_18_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 189 \
    name spk_sum_19_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_19_load_out \
    op interface \
    ports { spk_sum_19_load_out { O 8 vector } spk_sum_19_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 190 \
    name spk_sum_20_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_20_load_out \
    op interface \
    ports { spk_sum_20_load_out { O 8 vector } spk_sum_20_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 191 \
    name spk_sum_21_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_21_load_out \
    op interface \
    ports { spk_sum_21_load_out { O 8 vector } spk_sum_21_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 192 \
    name spk_sum_22_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_22_load_out \
    op interface \
    ports { spk_sum_22_load_out { O 8 vector } spk_sum_22_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 193 \
    name spk_sum_23_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_23_load_out \
    op interface \
    ports { spk_sum_23_load_out { O 8 vector } spk_sum_23_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 194 \
    name spk_sum_24_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_24_load_out \
    op interface \
    ports { spk_sum_24_load_out { O 8 vector } spk_sum_24_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 195 \
    name spk_sum_25_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_25_load_out \
    op interface \
    ports { spk_sum_25_load_out { O 8 vector } spk_sum_25_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 196 \
    name spk_sum_26_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_26_load_out \
    op interface \
    ports { spk_sum_26_load_out { O 8 vector } spk_sum_26_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 197 \
    name spk_sum_27_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_27_load_out \
    op interface \
    ports { spk_sum_27_load_out { O 8 vector } spk_sum_27_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 198 \
    name spk_sum_28_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_28_load_out \
    op interface \
    ports { spk_sum_28_load_out { O 8 vector } spk_sum_28_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 199 \
    name spk_sum_29_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_29_load_out \
    op interface \
    ports { spk_sum_29_load_out { O 8 vector } spk_sum_29_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 200 \
    name spk_sum_30_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_30_load_out \
    op interface \
    ports { spk_sum_30_load_out { O 8 vector } spk_sum_30_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 201 \
    name spk_sum_31_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_31_load_out \
    op interface \
    ports { spk_sum_31_load_out { O 8 vector } spk_sum_31_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 202 \
    name spk_sum_32_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_32_load_out \
    op interface \
    ports { spk_sum_32_load_out { O 8 vector } spk_sum_32_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 203 \
    name spk_sum_33_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_33_load_out \
    op interface \
    ports { spk_sum_33_load_out { O 8 vector } spk_sum_33_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 204 \
    name spk_sum_34_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_34_load_out \
    op interface \
    ports { spk_sum_34_load_out { O 8 vector } spk_sum_34_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 205 \
    name spk_sum_35_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_35_load_out \
    op interface \
    ports { spk_sum_35_load_out { O 8 vector } spk_sum_35_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 206 \
    name spk_sum_36_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_36_load_out \
    op interface \
    ports { spk_sum_36_load_out { O 8 vector } spk_sum_36_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 207 \
    name spk_sum_37_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_37_load_out \
    op interface \
    ports { spk_sum_37_load_out { O 8 vector } spk_sum_37_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 208 \
    name spk_sum_38_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_38_load_out \
    op interface \
    ports { spk_sum_38_load_out { O 8 vector } spk_sum_38_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 209 \
    name spk_sum_39_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_39_load_out \
    op interface \
    ports { spk_sum_39_load_out { O 8 vector } spk_sum_39_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 210 \
    name spk_sum_40_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_40_load_out \
    op interface \
    ports { spk_sum_40_load_out { O 8 vector } spk_sum_40_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 211 \
    name spk_sum_41_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_41_load_out \
    op interface \
    ports { spk_sum_41_load_out { O 8 vector } spk_sum_41_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 212 \
    name spk_sum_42_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_42_load_out \
    op interface \
    ports { spk_sum_42_load_out { O 8 vector } spk_sum_42_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 213 \
    name spk_sum_43_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_43_load_out \
    op interface \
    ports { spk_sum_43_load_out { O 8 vector } spk_sum_43_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 214 \
    name spk_sum_44_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_44_load_out \
    op interface \
    ports { spk_sum_44_load_out { O 8 vector } spk_sum_44_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 215 \
    name spk_sum_45_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_45_load_out \
    op interface \
    ports { spk_sum_45_load_out { O 8 vector } spk_sum_45_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 216 \
    name spk_sum_46_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_46_load_out \
    op interface \
    ports { spk_sum_46_load_out { O 8 vector } spk_sum_46_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 217 \
    name spk_sum_47_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_47_load_out \
    op interface \
    ports { spk_sum_47_load_out { O 8 vector } spk_sum_47_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 218 \
    name spk_sum_48_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_48_load_out \
    op interface \
    ports { spk_sum_48_load_out { O 8 vector } spk_sum_48_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 219 \
    name spk_sum_49_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_49_load_out \
    op interface \
    ports { spk_sum_49_load_out { O 8 vector } spk_sum_49_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 220 \
    name spk_sum_50_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_50_load_out \
    op interface \
    ports { spk_sum_50_load_out { O 8 vector } spk_sum_50_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 221 \
    name spk_sum_51_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_51_load_out \
    op interface \
    ports { spk_sum_51_load_out { O 8 vector } spk_sum_51_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 222 \
    name spk_sum_52_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_52_load_out \
    op interface \
    ports { spk_sum_52_load_out { O 8 vector } spk_sum_52_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 223 \
    name spk_sum_53_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_53_load_out \
    op interface \
    ports { spk_sum_53_load_out { O 8 vector } spk_sum_53_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 224 \
    name spk_sum_54_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_54_load_out \
    op interface \
    ports { spk_sum_54_load_out { O 8 vector } spk_sum_54_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 225 \
    name spk_sum_55_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_55_load_out \
    op interface \
    ports { spk_sum_55_load_out { O 8 vector } spk_sum_55_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 226 \
    name spk_sum_56_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_56_load_out \
    op interface \
    ports { spk_sum_56_load_out { O 8 vector } spk_sum_56_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 227 \
    name spk_sum_57_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_57_load_out \
    op interface \
    ports { spk_sum_57_load_out { O 8 vector } spk_sum_57_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 228 \
    name spk_sum_58_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_58_load_out \
    op interface \
    ports { spk_sum_58_load_out { O 8 vector } spk_sum_58_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 229 \
    name spk_sum_59_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_59_load_out \
    op interface \
    ports { spk_sum_59_load_out { O 8 vector } spk_sum_59_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 230 \
    name spk_sum_60_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_60_load_out \
    op interface \
    ports { spk_sum_60_load_out { O 8 vector } spk_sum_60_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 231 \
    name spk_sum_61_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_61_load_out \
    op interface \
    ports { spk_sum_61_load_out { O 8 vector } spk_sum_61_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 232 \
    name spk_sum_62_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_62_load_out \
    op interface \
    ports { spk_sum_62_load_out { O 8 vector } spk_sum_62_load_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 233 \
    name spk_sum_63_load_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_spk_sum_63_load_out \
    op interface \
    ports { spk_sum_63_load_out { O 8 vector } spk_sum_63_load_out_ap_vld { O 1 bit } } \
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
set InstName imu_snn_flow_control_loop_pipe_sequential_init_U
set CompName imu_snn_flow_control_loop_pipe_sequential_init
set name flow_control_loop_pipe_sequential_init
if {${::AESL::PGuard_autocg_gen} && ${::AESL::PGuard_autocg_ipmgen}} {
if {[info proc ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control] == "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control"} {
eval "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control { \
    name ${name} \
    prefix imu_snn_ \
}"
} else {
puts "@W \[IMPL-107\] Cannot find ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control, check your platform lib"
}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $CompName BINDTYPE interface TYPE internal_upc_flow_control INSTNAME $InstName
}


