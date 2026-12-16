# This script segment is generated automatically by AutoPilot

if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_cnn_mac_muladd_24s_8s_32s_32_4_1 BINDTYPE {op} TYPE {all} IMPL {dsp_slice} LATENCY 3
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_cnn_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_156_5_VITIS_LOOP_158_6_weights_FC1_Bbkb BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_cnn_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_156_5_VITIS_LOOP_158_6_weights_FC1_Wcud BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


# clear list
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_begin
    cg_default_interface_gen_bundle_begin
    AESL_LIB_XILADAPTER::native_axis_begin
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 245 \
    name gap_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_load \
    op interface \
    ports { gap_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 246 \
    name gap_1_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_1_load \
    op interface \
    ports { gap_1_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 247 \
    name gap_2_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_2_load \
    op interface \
    ports { gap_2_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 248 \
    name gap_3_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_3_load \
    op interface \
    ports { gap_3_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 249 \
    name gap_4_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_4_load \
    op interface \
    ports { gap_4_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 250 \
    name gap_5_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_5_load \
    op interface \
    ports { gap_5_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 251 \
    name gap_6_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_6_load \
    op interface \
    ports { gap_6_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 252 \
    name gap_7_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_7_load \
    op interface \
    ports { gap_7_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 253 \
    name gap_8_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_8_load \
    op interface \
    ports { gap_8_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 254 \
    name gap_9_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_9_load \
    op interface \
    ports { gap_9_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 255 \
    name gap_10_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_10_load \
    op interface \
    ports { gap_10_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 256 \
    name gap_11_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_11_load \
    op interface \
    ports { gap_11_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 257 \
    name gap_12_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_12_load \
    op interface \
    ports { gap_12_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 258 \
    name gap_13_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_13_load \
    op interface \
    ports { gap_13_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 259 \
    name gap_14_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_14_load \
    op interface \
    ports { gap_14_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 260 \
    name gap_15_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_15_load \
    op interface \
    ports { gap_15_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 261 \
    name gap_16_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_16_load \
    op interface \
    ports { gap_16_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 262 \
    name gap_17_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_17_load \
    op interface \
    ports { gap_17_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 263 \
    name gap_18_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_18_load \
    op interface \
    ports { gap_18_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 264 \
    name gap_19_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_19_load \
    op interface \
    ports { gap_19_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 265 \
    name gap_20_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_20_load \
    op interface \
    ports { gap_20_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 266 \
    name gap_21_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_21_load \
    op interface \
    ports { gap_21_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 267 \
    name gap_22_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_22_load \
    op interface \
    ports { gap_22_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 268 \
    name gap_23_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_23_load \
    op interface \
    ports { gap_23_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 269 \
    name gap_24_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_24_load \
    op interface \
    ports { gap_24_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 270 \
    name gap_25_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_25_load \
    op interface \
    ports { gap_25_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 271 \
    name gap_26_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_26_load \
    op interface \
    ports { gap_26_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 272 \
    name gap_27_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_27_load \
    op interface \
    ports { gap_27_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 273 \
    name gap_28_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_28_load \
    op interface \
    ports { gap_28_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 274 \
    name gap_29_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_29_load \
    op interface \
    ports { gap_29_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 275 \
    name gap_30_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_30_load \
    op interface \
    ports { gap_30_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 276 \
    name gap_31_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_31_load \
    op interface \
    ports { gap_31_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 277 \
    name gap_32_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_32_load \
    op interface \
    ports { gap_32_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 278 \
    name gap_33_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_33_load \
    op interface \
    ports { gap_33_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 279 \
    name gap_34_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_34_load \
    op interface \
    ports { gap_34_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 280 \
    name gap_35_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_35_load \
    op interface \
    ports { gap_35_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 281 \
    name gap_36_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_36_load \
    op interface \
    ports { gap_36_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 282 \
    name gap_37_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_37_load \
    op interface \
    ports { gap_37_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 283 \
    name gap_38_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_38_load \
    op interface \
    ports { gap_38_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 284 \
    name gap_39_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_39_load \
    op interface \
    ports { gap_39_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 285 \
    name gap_40_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_40_load \
    op interface \
    ports { gap_40_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 286 \
    name gap_41_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_41_load \
    op interface \
    ports { gap_41_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 287 \
    name gap_42_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_42_load \
    op interface \
    ports { gap_42_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 288 \
    name gap_43_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_43_load \
    op interface \
    ports { gap_43_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 289 \
    name gap_44_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_44_load \
    op interface \
    ports { gap_44_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 290 \
    name gap_45_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_45_load \
    op interface \
    ports { gap_45_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 291 \
    name gap_46_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_46_load \
    op interface \
    ports { gap_46_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 292 \
    name gap_47_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_47_load \
    op interface \
    ports { gap_47_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 293 \
    name gap_48_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_48_load \
    op interface \
    ports { gap_48_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 294 \
    name gap_49_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_49_load \
    op interface \
    ports { gap_49_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 295 \
    name gap_50_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_50_load \
    op interface \
    ports { gap_50_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 296 \
    name gap_51_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_51_load \
    op interface \
    ports { gap_51_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 297 \
    name gap_52_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_52_load \
    op interface \
    ports { gap_52_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 298 \
    name gap_53_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_53_load \
    op interface \
    ports { gap_53_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 299 \
    name gap_54_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_54_load \
    op interface \
    ports { gap_54_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 300 \
    name gap_55_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_55_load \
    op interface \
    ports { gap_55_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 301 \
    name gap_56_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_56_load \
    op interface \
    ports { gap_56_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 302 \
    name gap_57_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_57_load \
    op interface \
    ports { gap_57_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 303 \
    name gap_58_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_58_load \
    op interface \
    ports { gap_58_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 304 \
    name gap_59_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_59_load \
    op interface \
    ports { gap_59_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 305 \
    name gap_60_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_60_load \
    op interface \
    ports { gap_60_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 306 \
    name gap_61_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_61_load \
    op interface \
    ports { gap_61_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 307 \
    name gap_62_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_62_load \
    op interface \
    ports { gap_62_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 308 \
    name gap_63_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_63_load \
    op interface \
    ports { gap_63_load { I 24 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 309 \
    name dense1_6465_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_6465_out \
    op interface \
    ports { dense1_6465_out { O 16 vector } dense1_6465_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 310 \
    name dense1_6363_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_6363_out \
    op interface \
    ports { dense1_6363_out { O 16 vector } dense1_6363_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 311 \
    name dense1_6261_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_6261_out \
    op interface \
    ports { dense1_6261_out { O 16 vector } dense1_6261_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 312 \
    name dense1_6159_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_6159_out \
    op interface \
    ports { dense1_6159_out { O 16 vector } dense1_6159_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 313 \
    name dense1_6057_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_6057_out \
    op interface \
    ports { dense1_6057_out { O 16 vector } dense1_6057_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 314 \
    name dense1_5955_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_5955_out \
    op interface \
    ports { dense1_5955_out { O 16 vector } dense1_5955_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 315 \
    name dense1_5853_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_5853_out \
    op interface \
    ports { dense1_5853_out { O 16 vector } dense1_5853_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 316 \
    name dense1_5751_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_5751_out \
    op interface \
    ports { dense1_5751_out { O 16 vector } dense1_5751_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 317 \
    name dense1_5649_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_5649_out \
    op interface \
    ports { dense1_5649_out { O 16 vector } dense1_5649_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 318 \
    name dense1_5547_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_5547_out \
    op interface \
    ports { dense1_5547_out { O 16 vector } dense1_5547_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 319 \
    name dense1_5445_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_5445_out \
    op interface \
    ports { dense1_5445_out { O 16 vector } dense1_5445_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 320 \
    name dense1_5343_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_5343_out \
    op interface \
    ports { dense1_5343_out { O 16 vector } dense1_5343_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 321 \
    name dense1_5241_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_5241_out \
    op interface \
    ports { dense1_5241_out { O 16 vector } dense1_5241_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 322 \
    name dense1_5139_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_5139_out \
    op interface \
    ports { dense1_5139_out { O 16 vector } dense1_5139_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 323 \
    name dense1_5037_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_5037_out \
    op interface \
    ports { dense1_5037_out { O 16 vector } dense1_5037_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 324 \
    name dense1_4935_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_4935_out \
    op interface \
    ports { dense1_4935_out { O 16 vector } dense1_4935_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 325 \
    name dense1_4833_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_4833_out \
    op interface \
    ports { dense1_4833_out { O 16 vector } dense1_4833_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 326 \
    name dense1_4731_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_4731_out \
    op interface \
    ports { dense1_4731_out { O 16 vector } dense1_4731_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 327 \
    name dense1_4629_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_4629_out \
    op interface \
    ports { dense1_4629_out { O 16 vector } dense1_4629_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 328 \
    name dense1_4527_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_4527_out \
    op interface \
    ports { dense1_4527_out { O 16 vector } dense1_4527_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 329 \
    name dense1_4425_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_4425_out \
    op interface \
    ports { dense1_4425_out { O 16 vector } dense1_4425_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 330 \
    name dense1_4323_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_4323_out \
    op interface \
    ports { dense1_4323_out { O 16 vector } dense1_4323_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 331 \
    name dense1_4221_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_4221_out \
    op interface \
    ports { dense1_4221_out { O 16 vector } dense1_4221_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 332 \
    name dense1_4119_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_4119_out \
    op interface \
    ports { dense1_4119_out { O 16 vector } dense1_4119_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 333 \
    name dense1_4017_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_4017_out \
    op interface \
    ports { dense1_4017_out { O 16 vector } dense1_4017_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 334 \
    name dense1_3915_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_3915_out \
    op interface \
    ports { dense1_3915_out { O 16 vector } dense1_3915_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 335 \
    name dense1_3813_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_3813_out \
    op interface \
    ports { dense1_3813_out { O 16 vector } dense1_3813_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 336 \
    name dense1_3711_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_3711_out \
    op interface \
    ports { dense1_3711_out { O 16 vector } dense1_3711_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 337 \
    name dense1_369_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_369_out \
    op interface \
    ports { dense1_369_out { O 16 vector } dense1_369_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 338 \
    name dense1_357_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_357_out \
    op interface \
    ports { dense1_357_out { O 16 vector } dense1_357_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 339 \
    name dense1_345_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_345_out \
    op interface \
    ports { dense1_345_out { O 16 vector } dense1_345_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 340 \
    name dense1_333_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_333_out \
    op interface \
    ports { dense1_333_out { O 16 vector } dense1_333_out_ap_vld { O 1 bit } } \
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


