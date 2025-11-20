; HEADER_BLOCK_START
; BambuStudio 02.04.00.70
; model printing time: 11m 59s; total estimated time: 19m 9s
; total layer number: 50
; total filament length [mm] : 1983.57
; total filament volume [cm^3] : 4771.04
; total filament weight [g] : 6.01
; filament_density: 1.26
; filament_diameter: 1.75
; max_z_height: 10.00
; filament: 1
; HEADER_BLOCK_END

; CONFIG_BLOCK_START
; accel_to_decel_enable = 0
; accel_to_decel_factor = 50%
; activate_air_filtration = 0
; additional_cooling_fan_speed = 70
; apply_scarf_seam_on_circles = 1
; apply_top_surface_compensation = 0
; auto_disable_filter_on_overheat = 0
; auxiliary_fan = 0
; avoid_crossing_wall_includes_support = 0
; bed_custom_model = 
; bed_custom_texture = 
; bed_exclude_area = 
; bed_temperature_formula = by_first_filament
; before_layer_change_gcode = 
; best_object_pos = 0.5,0.5
; bottom_color_penetration_layers = 3
; bottom_shell_layers = 3
; bottom_shell_thickness = 0
; bottom_surface_pattern = monotonic
; bridge_angle = 0
; bridge_flow = 1
; bridge_no_support = 0
; bridge_speed = 50
; brim_object_gap = 0.1
; brim_type = auto_brim
; brim_width = 5
; chamber_temperatures = 0
; change_filament_gcode = ;===== A1 20251031 =======================\nM1007 S0 ; turn off mass estimation\nG392 S0\nM620 S[next_extruder]A\nM204 S9000\nG1 Z{max_layer_z + 3.0} F1200\n\nM400\nM106 P1 S0\nM106 P2 S0\n{if old_filament_temp > 142 && next_extruder < 255}\nM104 S[old_filament_temp]\n{endif}\n\nG1 X267 F18000\n\n{if long_retractions_when_cut[previous_extruder]}\nM620.11 S1 I[previous_extruder] E-{retraction_distances_when_cut[previous_extruder]} F1200\n{else}\nM620.11 S0\n{endif}\nM400\n\nM620.1 E F{flush_volumetric_speeds[previous_extruder]/2.4053*60} T{flush_temperatures[previous_extruder]}\nM620.10 A0 F{flush_volumetric_speeds[previous_extruder]/2.4053*60}\nT[next_extruder]\nM620.1 E F{flush_volumetric_speeds[next_extruder]/2.4053*60} T{flush_temperatures[next_extruder]}\nM620.10 A1 F{flush_volumetric_speeds[next_extruder]/2.4053*60} L[flush_length] H[nozzle_diameter] T{flush_temperatures[next_extruder]}\n\nG1 Y128 F9000\n\n{if next_extruder < 255}\n\n{if long_retractions_when_cut[previous_extruder]}\nM620.11 S1 I[previous_extruder] E{retraction_distances_when_cut[previous_extruder]} F{flush_volumetric_speeds[previous_extruder]/2.4053*60}\nM628 S1\nG92 E0\nG1 E{retraction_distances_when_cut[previous_extruder]} F{flush_volumetric_speeds[previous_extruder]/2.4053*60}\nM400\nM629 S1\n{else}\nM620.11 S0\n{endif}\n\nM400\nG92 E0\nM628 S0\n\n{if flush_length_1 > 1}\n; FLUSH_START\n; always use highest temperature to flush\nM400\nM1002 set_filament_type:UNKNOWN\nM109 S[flush_temperatures[next_extruder]]\nM106 P1 S60\n{if flush_length_1 > 23.7}\nG1 E23.7 F{flush_volumetric_speeds[previous_extruder]/2.4053*60} ; do not need pulsatile flushing for start part\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{flush_volumetric_speeds[previous_extruder]/2.4053*60}\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\n{else}\nG1 E{flush_length_1} F{flush_volumetric_speeds[previous_extruder]/2.4053*60}\n{endif}\n; FLUSH_END\nG1 E-[old_retract_length_toolchange] F1800\nG1 E[old_retract_length_toolchange] F300\nM400\nM1002 set_filament_type:{filament_type[next_extruder]}\n{endif}\n\n{if flush_length_1 > 45 && flush_length_2 > 1}\n; WIPE\nM400\nM106 P1 S178\nM400 S3\nG1 X-38.2 F18000\nG1 X-48.2 F3000\nG1 X-38.2 F18000\nG1 X-48.2 F3000\nG1 X-38.2 F18000\nG1 X-48.2 F3000\nM400\nM106 P1 S0\n{endif}\n\n{if flush_length_2 > 1}\nM106 P1 S60\n; FLUSH_START\nG1 E{flush_length_2 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_2 * 0.02} F50\n; FLUSH_END\nG1 E-[new_retract_length_toolchange] F1800\nG1 E[new_retract_length_toolchange] F300\n{endif}\n\n{if flush_length_2 > 45 && flush_length_3 > 1}\n; WIPE\nM400\nM106 P1 S178\nM400 S3\nG1 X-38.2 F18000\nG1 X-48.2 F3000\nG1 X-38.2 F18000\nG1 X-48.2 F3000\nG1 X-38.2 F18000\nG1 X-48.2 F3000\nM400\nM106 P1 S0\n{endif}\n\n{if flush_length_3 > 1}\nM106 P1 S60\n; FLUSH_START\nG1 E{flush_length_3 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_3 * 0.02} F50\n; FLUSH_END\nG1 E-[new_retract_length_toolchange] F1800\nG1 E[new_retract_length_toolchange] F300\n{endif}\n\n{if flush_length_3 > 45 && flush_length_4 > 1}\n; WIPE\nM400\nM106 P1 S178\nM400 S3\nG1 X-38.2 F18000\nG1 X-48.2 F3000\nG1 X-38.2 F18000\nG1 X-48.2 F3000\nG1 X-38.2 F18000\nG1 X-48.2 F3000\nM400\nM106 P1 S0\n{endif}\n\n{if flush_length_4 > 1}\nM106 P1 S60\n; FLUSH_START\nG1 E{flush_length_4 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_4 * 0.02} F50\n; FLUSH_END\n{endif}\n\nM629\n\nM400\nM106 P1 S60\nM109 S[new_filament_temp]\nG1 E6 F{flush_volumetric_speeds[next_extruder]/2.4053*60} ;Compensate for filament spillage during waiting temperature\nM400\nG92 E0\nG1 E-[new_retract_length_toolchange] F1800\nM400\nM106 P1 S178\nM400 S3\nG1 X-38.2 F18000\nG1 X-48.2 F3000\nG1 X-38.2 F18000\nG1 X-48.2 F3000\nG1 X-38.2 F18000\nG1 X-48.2 F3000\nG1 X-38.2 F18000\nG1 X-48.2 F3000\nM400\nG1 Z{max_layer_z + 3.0} F3000\nM106 P1 S0\n{if layer_z <= (initial_layer_print_height + 0.001)}\nM204 S[initial_layer_acceleration]\n{else}\nM204 S[default_acceleration]\n{endif}\n{else}\nG1 X[x_after_toolchange] Y[y_after_toolchange] Z[z_after_toolchange] F12000\n{endif}\n\nM622.1 S0\nM9833 F{outer_wall_volumetric_speed/2.4} A0.3 ; cali dynamic extrusion compensation\nM1002 judge_flag filament_need_cali_flag\nM622 J1\n  G92 E0\n  G1 E-[new_retract_length_toolchange] F1800\n  M400\n  \n  M106 P1 S178\n  M400 S4\n  G1 X-38.2 F18000\n  G1 X-48.2 F3000\n  G1 X-38.2 F18000 ;wipe and shake\n  G1 X-48.2 F3000\n  G1 X-38.2 F12000 ;wipe and shake\n  G1 X-48.2 F3000\n  M400\n  M106 P1 S0 \nM623\n\nM621 S[next_extruder]A\nG392 S0\n\nM1007 S1\n
; circle_compensation_manual_offset = 0
; circle_compensation_speed = 200
; close_fan_the_first_x_layers = 1
; complete_print_exhaust_fan_speed = 70
; cool_plate_temp = 35
; cool_plate_temp_initial_layer = 35
; cooling_filter_enabled = 0
; counter_coef_1 = 0
; counter_coef_2 = 0.008
; counter_coef_3 = -0.041
; counter_limit_max = 0.033
; counter_limit_min = -0.035
; curr_bed_type = Textured PEI Plate
; default_acceleration = 6000
; default_filament_colour = ""
; default_filament_profile = "Bambu PLA Basic @BBL A1"
; default_jerk = 0
; default_nozzle_volume_type = Standard
; default_print_profile = 0.20mm Standard @BBL A1
; deretraction_speed = 30
; detect_floating_vertical_shell = 1
; detect_narrow_internal_solid_infill = 1
; detect_overhang_wall = 1
; detect_thin_wall = 0
; diameter_limit = 50
; draft_shield = disabled
; during_print_exhaust_fan_speed = 70
; elefant_foot_compensation = 0.075
; embedding_wall_into_infill = 0
; enable_arc_fitting = 1
; enable_circle_compensation = 0
; enable_height_slowdown = 0
; enable_long_retraction_when_cut = 2
; enable_overhang_bridge_fan = 1
; enable_overhang_speed = 1
; enable_pre_heating = 0
; enable_pressure_advance = 0
; enable_prime_tower = 0
; enable_support = 0
; enable_wrapping_detection = 0
; enforce_support_layers = 0
; eng_plate_temp = 0
; eng_plate_temp_initial_layer = 0
; ensure_vertical_shell_thickness = enabled
; exclude_object = 1
; extruder_ams_count = 1#0|4#0;
; extruder_clearance_dist_to_rod = 56.5
; extruder_clearance_height_to_lid = 256
; extruder_clearance_height_to_rod = 25
; extruder_clearance_max_radius = 73
; extruder_colour = #018001
; extruder_max_nozzle_count = 1
; extruder_nozzle_stats = Standard#1
; extruder_offset = 0x0
; extruder_printable_area = 
; extruder_type = Direct Drive
; extruder_variant_list = "Direct Drive Standard"
; fan_cooling_layer_time = 80
; fan_direction = undefine
; fan_max_speed = 80
; fan_min_speed = 60
; filament_adaptive_volumetric_speed = 0
; filament_adhesiveness_category = 100
; filament_change_length = 5
; filament_change_length_nc = 10
; filament_colour = #00AE42
; filament_colour_type = 1
; filament_cooling_before_tower = 10
; filament_cost = 24.99
; filament_density = 1.26
; filament_diameter = 1.75
; filament_end_gcode = "; filament end gcode \n\n"
; filament_extruder_variant = "Direct Drive Standard"
; filament_flow_ratio = 0.98
; filament_flush_temp = 0
; filament_flush_volumetric_speed = 0
; filament_ids = GFA00
; filament_is_support = 0
; filament_long_retractions_when_cut = 1
; filament_map = 1
; filament_map_2 = 0
; filament_map_mode = Auto For Flush
; filament_max_volumetric_speed = 21
; filament_minimal_purge_on_wipe_tower = 15
; filament_multi_colour = #00AE42
; filament_notes = 
; filament_nozzle_map = 0
; filament_pre_cooling_temperature = 0
; filament_pre_cooling_temperature_nc = 0
; filament_prime_volume = 30
; filament_prime_volume_nc = 60
; filament_printable = 3
; filament_ramming_travel_time = 0
; filament_ramming_travel_time_nc = 0
; filament_ramming_volumetric_speed = -1
; filament_ramming_volumetric_speed_nc = -1
; filament_retract_length_nc = 14
; filament_retraction_distances_when_cut = 18
; filament_scarf_gap = 0%
; filament_scarf_height = 10%
; filament_scarf_length = 10
; filament_scarf_seam_type = none
; filament_self_index = 1
; filament_settings_id = "Bambu PLA Basic @BBL A1"
; filament_shrink = 100%
; filament_soluble = 0
; filament_start_gcode = "; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\n\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}"
; filament_type = PLA
; filament_velocity_adaptation_factor = 1
; filament_vendor = "Bambu Lab"
; filament_volume_map = 0
; filename_format = {input_filename_base}_{filament_type[0]}_{print_time}.gcode
; fill_multiline = 1
; filter_out_gap_fill = 0
; first_layer_print_sequence = 0
; first_x_layer_fan_speed = 0
; flush_into_infill = 0
; flush_into_objects = 0
; flush_into_support = 1
; flush_multiplier = 1
; flush_volumes_matrix = 0
; flush_volumes_vector = 140,140
; full_fan_speed_layer = 0
; fuzzy_skin = none
; fuzzy_skin_point_distance = 0.8
; fuzzy_skin_thickness = 0.3
; gap_infill_speed = 250
; gcode_add_line_number = 0
; gcode_flavor = marlin
; grab_length = 17.4
; group_algo_with_time = 0
; has_scarf_joint_seam = 0
; head_wrap_detect_zone = 226x224,256x224,256x256,226x256
; hole_coef_1 = 0
; hole_coef_2 = -0.008
; hole_coef_3 = 0.23415
; hole_limit_max = 0.22
; hole_limit_min = 0.088
; host_type = octoprint
; hot_plate_temp = 65
; hot_plate_temp_initial_layer = 65
; hotend_cooling_rate = 2
; hotend_heating_rate = 2
; impact_strength_z = 13.8
; independent_support_layer_height = 1
; infill_combination = 0
; infill_direction = 45
; infill_instead_top_bottom_surfaces = 0
; infill_jerk = 9
; infill_lock_depth = 1
; infill_rotate_step = 0
; infill_shift_step = 0.4
; infill_wall_overlap = 15%
; initial_layer_acceleration = 500
; initial_layer_flow_ratio = 1
; initial_layer_infill_speed = 105
; initial_layer_jerk = 9
; initial_layer_line_width = 0.5
; initial_layer_print_height = 0.2
; initial_layer_speed = 50
; initial_layer_travel_acceleration = 6000
; inner_wall_acceleration = 0
; inner_wall_jerk = 9
; inner_wall_line_width = 0.45
; inner_wall_speed = 300
; interface_shells = 0
; interlocking_beam = 0
; interlocking_beam_layer_count = 2
; interlocking_beam_width = 0.8
; interlocking_boundary_avoidance = 2
; interlocking_depth = 2
; interlocking_orientation = 22.5
; internal_bridge_support_thickness = 0.8
; internal_solid_infill_line_width = 0.42
; internal_solid_infill_pattern = zig-zag
; internal_solid_infill_speed = 250
; ironing_direction = 45
; ironing_flow = 10%
; ironing_inset = 0.21
; ironing_pattern = zig-zag
; ironing_spacing = 0.15
; ironing_speed = 30
; ironing_type = no ironing
; is_infill_first = 0
; layer_change_gcode = ; layer num/total_layer_count: {layer_num+1}/[total_layer_count]\n; update layer progress\nM73 L{layer_num+1}\nM991 S0 P{layer_num} ;notify layer change
; layer_height = 0.2
; line_width = 0.42
; locked_skeleton_infill_pattern = zigzag
; locked_skin_infill_pattern = crosszag
; long_retractions_when_cut = 0
; long_retractions_when_ec = 0
; machine_end_gcode = ;===== date: 20231229 =====================\nG392 S0 ;turn off nozzle clog detect\n\nM400 ; wait for buffer to clear\nG92 E0 ; zero the extruder\nG1 E-0.8 F1800 ; retract\nG1 Z{max_layer_z + 0.5} F900 ; lower z a little\nG1 X0 Y{first_layer_center_no_wipe_tower[1]} F18000 ; move to safe pos\nG1 X-13.0 F3000 ; move to safe pos\n{if !spiral_mode && print_sequence != "by object"}\nM1002 judge_flag timelapse_record_flag\nM622 J1\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM400 P100\nM971 S11 C11 O0\nM991 S0 P-1 ;end timelapse at safe pos\nM623\n{endif}\n\nM140 S0 ; turn off bed\nM106 S0 ; turn off fan\nM106 P2 S0 ; turn off remote part cooling fan\nM106 P3 S0 ; turn off chamber cooling fan\n\n;G1 X27 F15000 ; wipe\n\n; pull back filament to AMS\nM620 S255\nG1 X267 F15000\nT255\nG1 X-28.5 F18000\nG1 X-48.2 F3000\nG1 X-28.5 F18000\nG1 X-48.2 F3000\nM621 S255\n\nM104 S0 ; turn off hotend\n\nM400 ; wait all motion done\nM17 S\nM17 Z0.4 ; lower z motor current to reduce impact if there is something in the bottom\n{if (max_layer_z + 100.0) < 256}\n    G1 Z{max_layer_z + 100.0} F600\n    G1 Z{max_layer_z +98.0}\n{else}\n    G1 Z256 F600\n    G1 Z256\n{endif}\nM400 P100\nM17 R ; restore z current\n\nG90\nG1 X-48 Y180 F3600\n\nM220 S100  ; Reset feedrate magnitude\nM201.2 K1.0 ; Reset acc magnitude\nM73.2   R1.0 ;Reset left time magnitude\nM1002 set_gcode_claim_speed_level : 0\n\n;=====printer finish  sound=========\nM17\nM400 S1\nM1006 S1\nM1006 A0 B20 L100 C37 D20 M40 E42 F20 N60\nM1006 A0 B10 L100 C44 D10 M60 E44 F10 N60\nM1006 A0 B10 L100 C46 D10 M80 E46 F10 N80\nM1006 A44 B20 L100 C39 D20 M60 E48 F20 N60\nM1006 A0 B10 L100 C44 D10 M60 E44 F10 N60\nM1006 A0 B10 L100 C0 D10 M60 E0 F10 N60\nM1006 A0 B10 L100 C39 D10 M60 E39 F10 N60\nM1006 A0 B10 L100 C0 D10 M60 E0 F10 N60\nM1006 A0 B10 L100 C44 D10 M60 E44 F10 N60\nM1006 A0 B10 L100 C0 D10 M60 E0 F10 N60\nM1006 A0 B10 L100 C39 D10 M60 E39 F10 N60\nM1006 A0 B10 L100 C0 D10 M60 E0 F10 N60\nM1006 A0 B10 L100 C48 D10 M60 E44 F10 N80\nM1006 A0 B10 L100 C0 D10 M60 E0 F10  N80\nM1006 A44 B20 L100 C49 D20 M80 E41 F20 N80\nM1006 A0 B20 L100 C0 D20 M60 E0 F20 N80\nM1006 A0 B20 L100 C37 D20 M30 E37 F20 N60\nM1006 W\n;=====printer finish  sound=========\n\n;M17 X0.8 Y0.8 Z0.5 ; lower motor current to 45% power\nM400\nM18 X Y Z\n\n
; machine_hotend_change_time = 0
; machine_load_filament_time = 25
; machine_max_acceleration_e = 5000,5000
; machine_max_acceleration_extruding = 12000,12000
; machine_max_acceleration_retracting = 5000,5000
; machine_max_acceleration_travel = 9000,9000
; machine_max_acceleration_x = 12000,12000
; machine_max_acceleration_y = 12000,12000
; machine_max_acceleration_z = 1500,1500
; machine_max_jerk_e = 3,3
; machine_max_jerk_x = 9,9
; machine_max_jerk_y = 9,9
; machine_max_jerk_z = 3,3
; machine_max_speed_e = 30,30
; machine_max_speed_x = 500,200
; machine_max_speed_y = 500,200
; machine_max_speed_z = 30,30
; machine_min_extruding_rate = 0,0
; machine_min_travel_rate = 0,0
; machine_pause_gcode = M400 U1
; machine_prepare_compensation_time = 260
; machine_start_gcode = ;===== machine: A1 =========================\n;===== date: 20250822 ==================\nG392 S0\nM9833.2\n;M400\n;M73 P1.717\n\n;===== start to heat heatbead&hotend==========\nM1002 gcode_claim_action : 2\nM1002 set_filament_type:{filament_type[initial_no_support_extruder]}\nM104 S140\nM140 S[bed_temperature_initial_layer_single]\n\n;=====start printer sound ===================\nM17\nM400 S1\nM1006 S1\nM1006 A0 B10 L100 C37 D10 M60 E37 F10 N60\nM1006 A0 B10 L100 C41 D10 M60 E41 F10 N60\nM1006 A0 B10 L100 C44 D10 M60 E44 F10 N60\nM1006 A0 B10 L100 C0 D10 M60 E0 F10 N60\nM1006 A43 B10 L100 C46 D10 M70 E39 F10 N80\nM1006 A0 B10 L100 C0 D10 M60 E0 F10 N80\nM1006 A0 B10 L100 C43 D10 M60 E39 F10 N80\nM1006 A0 B10 L100 C0 D10 M60 E0 F10 N80\nM1006 A0 B10 L100 C41 D10 M80 E41 F10 N80\nM1006 A0 B10 L100 C44 D10 M80 E44 F10 N80\nM1006 A0 B10 L100 C49 D10 M80 E49 F10 N80\nM1006 A0 B10 L100 C0 D10 M80 E0 F10 N80\nM1006 A44 B10 L100 C48 D10 M60 E39 F10 N80\nM1006 A0 B10 L100 C0 D10 M60 E0 F10 N80\nM1006 A0 B10 L100 C44 D10 M80 E39 F10 N80\nM1006 A0 B10 L100 C0 D10 M60 E0 F10 N80\nM1006 A43 B10 L100 C46 D10 M60 E39 F10 N80\nM1006 W\nM18 \n;=====start printer sound ===================\n\n;=====avoid end stop =================\nG91\nG380 S2 Z40 F1200\nG380 S3 Z-15 F1200\nG90\n\n;===== reset machine status =================\n;M290 X39 Y39 Z8\nM204 S6000\n\nM630 S0 P0\nG91\nM17 Z0.3 ; lower the z-motor current\n\nG90\nM17 X0.65 Y1.2 Z0.6 ; reset motor current to default\nM960 S5 P1 ; turn on logo lamp\nG90\nM220 S100 ;Reset Feedrate\nM221 S100 ;Reset Flowrate\nM73.2   R1.0 ;Reset left time magnitude\n;M211 X0 Y0 Z0 ; turn off soft endstop to prevent protential logic problem\n\n;====== cog noise reduction=================\nM982.2 S1 ; turn on cog noise reduction\n\nM1002 gcode_claim_action : 13\n\nG28 X\nG91\nG1 Z5 F1200\nG90\nG0 X128 F30000\nG0 Y254 F3000\nG91\nG1 Z-5 F1200\n\nM109 S25 H140\n\nM17 E0.3\nM83\nG1 E10 F1200\nG1 E-0.5 F30\nM17 D\n\nG28 Z P0 T140; home z with low precision,permit 300deg temperature\nM104 S{nozzle_temperature_initial_layer[initial_extruder]}\n\nM1002 judge_flag build_plate_detect_flag\nM622 S1\n  G39.4\n  G90\n  G1 Z5 F1200\nM623\n\n;M400\n;M73 P1.717\n\n;===== prepare print temperature and material ==========\nM1002 gcode_claim_action : 24\n\nM400\n;G392 S1\nM211 X0 Y0 Z0 ;turn off soft endstop\nM975 S1 ; turn on\n\nG90\nG1 X-28.5 F30000\nG1 X-48.2 F3000\n\nM620 M ;enable remap\nM620 S[initial_no_support_extruder]A   ; switch material if AMS exist\n    M1002 gcode_claim_action : 4\n    M400\n    M1002 set_filament_type:UNKNOWN\n    M109 S[nozzle_temperature_initial_layer]\n    M104 S250\n    M400\n    T[initial_no_support_extruder]\n    G1 X-48.2 F3000\n    M400\n\n    M620.1 E F{flush_volumetric_speeds[initial_no_support_extruder]/2.4053*60} T{flush_temperatures[initial_no_support_extruder]}\n    M109 S250 ;set nozzle to common flush temp\n    M106 P1 S0\n    G92 E0\n    G1 E50 F200\n    M400\n    M1002 set_filament_type:{filament_type[initial_no_support_extruder]}\nM621 S[initial_no_support_extruder]A\n\nM109 S{flush_temperatures[initial_no_support_extruder]} H300\nG92 E0\nG1 E50 F200 ; lower extrusion speed to avoid clog\nM400\nM106 P1 S178\nG92 E0\nG1 E5 F200\nM104 S{nozzle_temperature_initial_layer[initial_no_support_extruder]}\nG92 E0\nG1 E-0.5 F300\n\nG1 X-28.5 F30000\nG1 X-48.2 F3000\nG1 X-28.5 F30000 ;wipe and shake\nG1 X-48.2 F3000\nG1 X-28.5 F30000 ;wipe and shake\nG1 X-48.2 F3000\n\n;G392 S0\n\nM400\nM106 P1 S0\n;===== prepare print temperature and material end =====\n\n;M400\n;M73 P1.717\n\n;===== auto extrude cali start =========================\nM975 S1\n;G392 S1\n\nG90\nM83\nT1000\nG1 X-48.2 Y0 Z10 F10000\nM400\nM1002 set_filament_type:UNKNOWN\n\nM412 S1 ;  ===turn on  filament runout detection===\nM400 P10\nM620.3 W1; === turn on filament tangle detection===\nM400 S2\n\nM1002 set_filament_type:{filament_type[initial_no_support_extruder]}\n\n;M1002 set_flag extrude_cali_flag=1\nM1002 judge_flag extrude_cali_flag\n\nM622 J1\n    M1002 gcode_claim_action : 8\n\n    M109 S{nozzle_temperature[initial_extruder]}\n    G1 E10 F{outer_wall_volumetric_speed/2.4*60}\n    M983 F{outer_wall_volumetric_speed/2.4} A0.3 H[nozzle_diameter]; cali dynamic extrusion compensation\n\n    M106 P1 S255\n    M400 S5\n    G1 X-28.5 F18000\n    G1 X-48.2 F3000\n    G1 X-28.5 F18000 ;wipe and shake\n    G1 X-48.2 F3000\n    G1 X-28.5 F12000 ;wipe and shake\n    G1 X-48.2 F3000\n    M400\n    M106 P1 S0\n\n    M1002 judge_last_extrude_cali_success\n    M622 J0\n        M983 F{outer_wall_volumetric_speed/2.4} A0.3 H[nozzle_diameter]; cali dynamic extrusion compensation\n        M106 P1 S255\n        M400 S5\n        G1 X-28.5 F18000\n        G1 X-48.2 F3000\n        G1 X-28.5 F18000 ;wipe and shake\n        G1 X-48.2 F3000\n        G1 X-28.5 F12000 ;wipe and shake\n        M400\n        M106 P1 S0\n    M623\n    \n    G1 X-48.2 F3000\n    M400\n    M984 A0.1 E1 S1 F{outer_wall_volumetric_speed/2.4} H[nozzle_diameter]\n    M106 P1 S178\n    M400 S7\n    G1 X-28.5 F18000\n    G1 X-48.2 F3000\n    G1 X-28.5 F18000 ;wipe and shake\n    G1 X-48.2 F3000\n    G1 X-28.5 F12000 ;wipe and shake\n    G1 X-48.2 F3000\n    M400\n    M106 P1 S0\nM623 ; end of "draw extrinsic para cali paint"\n\n;G392 S0\n;===== auto extrude cali end ========================\n\n;M400\n;M73 P1.717\n\nM104 S170 ; prepare to wipe nozzle\nM106 S255 ; turn on fan\n\n;===== mech mode fast check start =====================\nM1002 gcode_claim_action : 3\n\nG1 X128 Y128 F20000\nG1 Z5 F1200\nM400 P200\nM970.3 Q1 A5 K0 O3\nM974 Q1 S2 P0\n\nM970.2 Q1 K1 W58 Z0.1\nM974 S2\n\nG1 X128 Y128 F20000\nG1 Z5 F1200\nM400 P200\nM970.3 Q0 A10 K0 O1\nM974 Q0 S2 P0\n\nM970.2 Q0 K1 W78 Z0.1\nM974 S2\n\nM975 S1\nG1 F30000\nG1 X0 Y5\nG28 X ; re-home XY\n\nG1 Z4 F1200\n\n;===== mech mode fast check end =======================\n\n;M400\n;M73 P1.717\n\n;===== wipe nozzle ===============================\nM1002 gcode_claim_action : 14\n\nM975 S1\nM106 S255 ; turn on fan (G28 has turn off fan)\nM211 S; push soft endstop status\nM211 X0 Y0 Z0 ;turn off Z axis endstop\n\n;===== remove waste by touching start =====\n\nM104 S170 ; set temp down to heatbed acceptable\n\nM83\nG1 E-1 F500\nG90\nM83\n\nM109 S170\nG0 X108 Y-0.5 F30000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X110 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X112 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X114 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X116 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X118 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X120 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X122 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X124 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X126 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X128 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X130 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X132 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X134 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X136 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X138 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X140 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X142 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X144 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X146 F10000\nG380 S3 Z-5 F1200\nG1 Z2 F1200\nG1 X148 F10000\nG380 S3 Z-5 F1200\n\nG1 Z5 F30000\n;===== remove waste by touching end =====\n\nG1 Z10 F1200\nG0 X118 Y261 F30000\nG1 Z5 F1200\nM109 S{nozzle_temperature_initial_layer[initial_extruder]-50}\n\nG28 Z P0 T300; home z with low precision,permit 300deg temperature\nG29.2 S0 ; turn off ABL\nM104 S140 ; prepare to abl\nG0 Z5 F20000\n\nG0 X128 Y261 F20000  ; move to exposed steel surface\nG0 Z-1.01 F1200      ; stop the nozzle\n\nG91\nG2 I1 J0 X2 Y0 F2000.1\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\n\nG90\nG1 Z10 F1200\n\n;===== brush material wipe nozzle =====\n\nG90\nG1 Y250 F30000\nG1 X55\nG1 Z1.300 F1200\nG1 Y262.5 F6000\nG91\nG1 X-35 F30000\nG1 Y-0.5\nG1 X45\nG1 Y-0.5\nG1 X-45\nG1 Y-0.5\nG1 X45\nG1 Y-0.5\nG1 X-45\nG1 Y-0.5\nG1 X45\nG1 Z5.000 F1200\n\nG90\nG1 X30 Y250.000 F30000\nG1 Z1.300 F1200\nG1 Y262.5 F6000\nG91\nG1 X35 F30000\nG1 Y-0.5\nG1 X-45\nG1 Y-0.5\nG1 X45\nG1 Y-0.5\nG1 X-45\nG1 Y-0.5\nG1 X45\nG1 Y-0.5\nG1 X-45\nG1 Z10.000 F1200\n\n;===== brush material wipe nozzle end =====\n\nG90\n;G0 X128 Y261 F20000  ; move to exposed steel surface\nG1 Y250 F30000\nG1 X138\nG1 Y261\nG0 Z-1.01 F1200      ; stop the nozzle\n\nG91\nG2 I1 J0 X2 Y0 F2000.1\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\nG2 I1 J0 X2\nG2 I-0.75 J0 X-1.5\n\nM109 S140\nM106 S255 ; turn on fan (G28 has turn off fan)\n\nM211 R; pop softend status\n\n;===== wipe nozzle end ================================\n\n;M400\n;M73 P1.717\n\n;===== bed leveling ==================================\nM1002 judge_flag g29_before_print_flag\n\nG90\nG1 Z5 F1200\nG1 X0 Y0 F30000\nG29.2 S1 ; turn on ABL\n\nM190 S[bed_temperature_initial_layer_single]; ensure bed temp\nM109 S140\nM106 S0 ; turn off fan , too noisy\n\nM622 J1\n    M1002 gcode_claim_action : 1\n    G29 A1 X{first_layer_print_min[0]} Y{first_layer_print_min[1]} I{first_layer_print_size[0]} J{first_layer_print_size[1]}\n    M400\n    M500 ; save cali data\nM623\n;===== bed leveling end ================================\n\n;===== home after wipe mouth============================\nM1002 judge_flag g29_before_print_flag\nM622 J0\n\n    M1002 gcode_claim_action : 13\n    G28\n\nM623\n\n;===== home after wipe mouth end =======================\n\n;M400\n;M73 P1.717\n\nG1 X108.000 Y-0.500 F30000\nG1 Z0.300 F1200\nM400\nG2814 Z0.32\n\nM104 S{nozzle_temperature_initial_layer[initial_extruder]} ; prepare to print\n\n;===== nozzle load line ===============================\n;G90\n;M83\n;G1 Z5 F1200\n;G1 X88 Y-0.5 F20000\n;G1 Z0.3 F1200\n\n;M109 S{nozzle_temperature_initial_layer[initial_extruder]}\n\n;G1 E2 F300\n;G1 X168 E4.989 F6000\n;G1 Z1 F1200\n;===== nozzle load line end ===========================\n\n;===== extrude cali test ===============================\n\nM400\n    M900 S\n    M900 C\n    G90\n    M83\n\n    M109 S{nozzle_temperature_initial_layer[initial_extruder]}\n    G0 X128 E8  F{outer_wall_volumetric_speed/(24/20)    * 60}\n    G0 X133 E.3742  F{outer_wall_volumetric_speed/(0.3*0.5)/4     * 60}\n    G0 X138 E.3742  F{outer_wall_volumetric_speed/(0.3*0.5)     * 60}\n    G0 X143 E.3742  F{outer_wall_volumetric_speed/(0.3*0.5)/4     * 60}\n    G0 X148 E.3742  F{outer_wall_volumetric_speed/(0.3*0.5)     * 60}\n    G0 X153 E.3742  F{outer_wall_volumetric_speed/(0.3*0.5)/4     * 60}\n    G91\n    G1 X1 Z-0.300\n    G1 X4\n    G1 Z1 F1200\n    G90\n    M400\n\nM900 R\n\nM1002 judge_flag extrude_cali_flag\nM622 J1\n    G90\n    G1 X108.000 Y1.000 F30000\n    G91\n    G1 Z-0.700 F1200\n    G90\n    M83\n    G0 X128 E10  F{outer_wall_volumetric_speed/(24/20)    * 60}\n    G0 X133 E.3742  F{outer_wall_volumetric_speed/(0.3*0.5)/4     * 60}\n    G0 X138 E.3742  F{outer_wall_volumetric_speed/(0.3*0.5)     * 60}\n    G0 X143 E.3742  F{outer_wall_volumetric_speed/(0.3*0.5)/4     * 60}\n    G0 X148 E.3742  F{outer_wall_volumetric_speed/(0.3*0.5)     * 60}\n    G0 X153 E.3742  F{outer_wall_volumetric_speed/(0.3*0.5)/4     * 60}\n    G91\n    G1 X1 Z-0.300\n    G1 X4\n    G1 Z1 F1200\n    G90\n    M400\nM623\n\nG1 Z0.2\n\n;M400\n;M73 P1.717\n\n;========turn off light and wait extrude temperature =============\nM1002 gcode_claim_action : 0\nM400\n\n;===== for Textured PEI Plate , lower the nozzle as the nozzle was touching topmost of the texture when homing ==\n;curr_bed_type={curr_bed_type}\n{if curr_bed_type=="Textured PEI Plate"}\nG29.1 Z{-0.02} ; for Textured PEI Plate\n{endif}\n\nM960 S1 P0 ; turn off laser\nM960 S2 P0 ; turn off laser\nM106 S0 ; turn off fan\nM106 P2 S0 ; turn off big fan\nM106 P3 S0 ; turn off chamber fan\n\nM975 S1 ; turn on mech mode supression\nG90\nM83\nT1000\n\nM211 X0 Y0 Z0 ;turn off soft endstop\n;G392 S1 ; turn on clog detection\nM1007 S1 ; turn on mass estimation\nG29.4\n
; machine_switch_extruder_time = 0
; machine_unload_filament_time = 29
; master_extruder_id = 1
; max_bridge_length = 0
; max_layer_height = 0.28
; max_travel_detour_distance = 0
; min_bead_width = 85%
; min_feature_size = 25%
; min_layer_height = 0.08
; minimum_sparse_infill_area = 15
; mmu_segmented_region_interlocking_depth = 0
; mmu_segmented_region_max_width = 0
; no_slow_down_for_cooling_on_outwalls = 0
; nozzle_diameter = 0.4
; nozzle_flush_dataset = 0
; nozzle_height = 4.76
; nozzle_temperature = 220
; nozzle_temperature_initial_layer = 220
; nozzle_temperature_range_high = 240
; nozzle_temperature_range_low = 190
; nozzle_type = stainless_steel
; nozzle_volume = 92
; nozzle_volume_type = Standard
; only_one_wall_first_layer = 0
; ooze_prevention = 0
; other_layers_print_sequence = 0
; other_layers_print_sequence_nums = 0
; outer_wall_acceleration = 5000
; outer_wall_jerk = 9
; outer_wall_line_width = 0.42
; outer_wall_speed = 200
; overhang_1_4_speed = 0
; overhang_2_4_speed = 50
; overhang_3_4_speed = 30
; overhang_4_4_speed = 10
; overhang_fan_speed = 100
; overhang_fan_threshold = 50%
; overhang_threshold_participating_cooling = 95%
; overhang_totally_speed = 10
; override_filament_scarf_seam_setting = 0
; physical_extruder_map = 0
; post_process = 
; pre_start_fan_time = 2
; precise_outer_wall = 0
; precise_z_height = 0
; pressure_advance = 0.02
; prime_tower_brim_width = 3
; prime_tower_enable_framework = 0
; prime_tower_extra_rib_length = 0
; prime_tower_fillet_wall = 1
; prime_tower_flat_ironing = 0
; prime_tower_infill_gap = 150%
; prime_tower_lift_height = -1
; prime_tower_lift_speed = 90
; prime_tower_max_speed = 90
; prime_tower_rib_wall = 1
; prime_tower_rib_width = 8
; prime_tower_skip_points = 1
; prime_tower_width = 35
; prime_volume_mode = Default
; print_compatible_printers = "Bambu Lab A1 0.4 nozzle"
; print_extruder_id = 1
; print_extruder_variant = "Direct Drive Standard"
; print_flow_ratio = 1
; print_sequence = by layer
; print_settings_id = 0.20mm Standard @BBL A1
; printable_area = 0x0,256x0,256x256,0x256
; printable_height = 256
; printer_extruder_id = 1
; printer_extruder_variant = "Direct Drive Standard"
; printer_model = Bambu Lab A1
; printer_notes = 
; printer_settings_id = Bambu Lab A1 0.4 nozzle
; printer_structure = i3
; printer_technology = FFF
; printer_variant = 0.4
; printhost_authorization_type = key
; printhost_ssl_ignore_revoke = 0
; printing_by_object_gcode = 
; process_notes = 
; raft_contact_distance = 0.1
; raft_expansion = 1.5
; raft_first_layer_density = 90%
; raft_first_layer_expansion = -1
; raft_layers = 0
; reduce_crossing_wall = 0
; reduce_fan_stop_start_freq = 1
; reduce_infill_retraction = 1
; required_nozzle_HRC = 3
; resolution = 0.012
; retract_before_wipe = 0%
; retract_length_toolchange = 2
; retract_lift_above = 0
; retract_lift_below = 255
; retract_restart_extra = 0
; retract_restart_extra_toolchange = 0
; retract_when_changing_layer = 1
; retraction_distances_when_cut = 18
; retraction_distances_when_ec = 0
; retraction_length = 0.8
; retraction_minimum_travel = 1
; retraction_speed = 30
; role_base_wipe_speed = 1
; scan_first_layer = 0
; scarf_angle_threshold = 155
; seam_gap = 15%
; seam_placement_away_from_overhangs = 0
; seam_position = aligned
; seam_slope_conditional = 1
; seam_slope_entire_loop = 0
; seam_slope_gap = 0
; seam_slope_inner_walls = 1
; seam_slope_min_length = 10
; seam_slope_start_height = 10%
; seam_slope_steps = 10
; seam_slope_type = none
; silent_mode = 0
; single_extruder_multi_material = 1
; skeleton_infill_density = 15%
; skeleton_infill_line_width = 0.45
; skin_infill_density = 15%
; skin_infill_depth = 2
; skin_infill_line_width = 0.45
; skirt_distance = 2
; skirt_height = 1
; skirt_loops = 0
; slice_closing_radius = 0.049
; slicing_mode = regular
; slow_down_for_layer_cooling = 1
; slow_down_layer_time = 6
; slow_down_min_speed = 20
; slowdown_end_acc = 100000
; slowdown_end_height = 400
; slowdown_end_speed = 1000
; slowdown_start_acc = 100000
; slowdown_start_height = 0
; slowdown_start_speed = 1000
; small_perimeter_speed = 50%
; small_perimeter_threshold = 0
; smooth_coefficient = 80
; smooth_speed_discontinuity_area = 1
; solid_infill_filament = 0
; sparse_infill_acceleration = 100%
; sparse_infill_anchor = 400%
; sparse_infill_anchor_max = 20
; sparse_infill_density = 15%
; sparse_infill_filament = 0
; sparse_infill_line_width = 0.45
; sparse_infill_pattern = grid
; sparse_infill_speed = 270
; spiral_mode = 0
; spiral_mode_max_xy_smoothing = 200%
; spiral_mode_smooth = 0
; standby_temperature_delta = -5
; start_end_points = 30x-3,54x245
; supertack_plate_temp = 45
; supertack_plate_temp_initial_layer = 45
; support_air_filtration = 0
; support_angle = 0
; support_base_pattern = default
; support_base_pattern_spacing = 2.5
; support_bottom_interface_spacing = 0.5
; support_bottom_z_distance = 0.2
; support_chamber_temp_control = 0
; support_cooling_filter = 0
; support_critical_regions_only = 0
; support_expansion = 0
; support_filament = 0
; support_interface_bottom_layers = 2
; support_interface_filament = 0
; support_interface_loop_pattern = 0
; support_interface_not_for_body = 1
; support_interface_pattern = auto
; support_interface_spacing = 0.5
; support_interface_speed = 80
; support_interface_top_layers = 2
; support_line_width = 0.42
; support_object_first_layer_gap = 0.2
; support_object_skip_flush = 0
; support_object_xy_distance = 0.35
; support_on_build_plate_only = 0
; support_remove_small_overhang = 1
; support_speed = 150
; support_style = default
; support_threshold_angle = 30
; support_top_z_distance = 0.2
; support_type = tree(auto)
; symmetric_infill_y_axis = 0
; temperature_vitrification = 45
; template_custom_gcode = 
; textured_plate_temp = 65
; textured_plate_temp_initial_layer = 65
; thick_bridges = 0
; thumbnail_size = 50x50
; time_lapse_gcode = ;===================== date: 20250206 =====================\n{if !spiral_mode && print_sequence != "by object"}\n; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer\n; SKIPPABLE_START\n; SKIPTYPE: timelapse\nM622.1 S1 ; for prev firmware, default turned on\nM1002 judge_flag timelapse_record_flag\nM622 J1\nG92 E0\nG1 Z{max_layer_z + 0.4}\nG1 X0 Y{first_layer_center_no_wipe_tower[1]} F18000 ; move to safe pos\nG1 X-48.2 F3000 ; move to safe pos\nM400\nM1004 S5 P1  ; external shutter\nM400 P300\nM971 S11 C11 O0\nG92 E0\nG1 X0 F18000\nM623\n\n; SKIPTYPE: head_wrap_detect\nM622.1 S1\nM1002 judge_flag g39_3rd_layer_detect_flag\nM622 J1\n    ; enable nozzle clog detect at 3rd layer\n    {if layer_num == 2}\n      M400\n      G90\n      M83\n      M204 S5000\n      G0 Z2 F4000\n      G0 X261 Y250 F20000\n      M400 P200\n      G39 S1\n      G0 Z2 F4000\n    {endif}\n\n\n    M622.1 S1\n    M1002 judge_flag g39_detection_flag\n    M622 J1\n      {if !in_head_wrap_detect_zone}\n        M622.1 S0\n        M1002 judge_flag g39_mass_exceed_flag\n        M622 J1\n        {if layer_num > 2}\n            G392 S0\n            M400\n            G90\n            M83\n            M204 S5000\n            G0 Z{max_layer_z + 0.4} F4000\n            G39.3 S1\n            G0 Z{max_layer_z + 0.4} F4000\n            G392 S0\n          {endif}\n        M623\n    {endif}\n    M623\nM623\n; SKIPPABLE_END\n{endif}\n
; timelapse_type = 0
; top_area_threshold = 200%
; top_color_penetration_layers = 5
; top_one_wall_type = all top
; top_shell_layers = 5
; top_shell_thickness = 1
; top_solid_infill_flow_ratio = 1
; top_surface_acceleration = 2000
; top_surface_jerk = 9
; top_surface_line_width = 0.42
; top_surface_pattern = monotonicline
; top_surface_speed = 200
; top_z_overrides_xy_distance = 0
; travel_acceleration = 10000
; travel_jerk = 9
; travel_speed = 700
; travel_speed_z = 0
; tree_support_branch_angle = 45
; tree_support_branch_diameter = 2
; tree_support_branch_diameter_angle = 5
; tree_support_branch_distance = 5
; tree_support_wall_count = -1
; upward_compatible_machine = "Bambu Lab H2D 0.4 nozzle";"Bambu Lab H2D Pro 0.4 nozzle";"Bambu Lab H2S 0.4 nozzle";"Bambu Lab P2S 0.4 nozzle";"Bambu Lab H2C 0.4 nozzle"
; use_firmware_retraction = 0
; use_relative_e_distances = 1
; vertical_shell_speed = 80%
; volumetric_speed_coefficients = "0 0 0 0 0 0"
; wall_distribution_count = 1
; wall_filament = 0
; wall_generator = classic
; wall_loops = 2
; wall_sequence = inner wall/outer wall
; wall_transition_angle = 10
; wall_transition_filter_deviation = 25%
; wall_transition_length = 100%
; wipe = 1
; wipe_distance = 2
; wipe_speed = 80%
; wipe_tower_no_sparse_layers = 0
; wipe_tower_rotation_angle = 0
; wipe_tower_x = 15
; wipe_tower_y = 220.697
; wrapping_detection_gcode = 
; wrapping_detection_layers = 20
; wrapping_exclude_area = 
; xy_contour_compensation = 0
; xy_hole_compensation = 0
; z_direction_outwall_speed_continuous = 0
; z_hop = 0.4
; z_hop_types = Auto Lift
; CONFIG_BLOCK_END

; EXECUTABLE_BLOCK_START
M73 P0 R19
M201 X12000 Y12000 Z1500 E5000
M203 X500 Y500 Z30 E30
M204 P12000 R5000 T12000
M205 X9.00 Y9.00 Z3.00 E3.00
; FEATURE: Custom
;===== machine: A1 =========================
;===== date: 20250822 ==================
G392 S0
M9833.2
;M400
;M73 P1.717

;===== start to heat heatbead&hotend==========
M1002 gcode_claim_action : 2
M1002 set_filament_type:PLA
M104 S140
M140 S65

;=====start printer sound ===================
M17
M400 S1
M1006 S1
M1006 A0 B10 L100 C37 D10 M60 E37 F10 N60
M1006 A0 B10 L100 C41 D10 M60 E41 F10 N60
M1006 A0 B10 L100 C44 D10 M60 E44 F10 N60
M1006 A0 B10 L100 C0 D10 M60 E0 F10 N60
M1006 A43 B10 L100 C46 D10 M70 E39 F10 N80
M1006 A0 B10 L100 C0 D10 M60 E0 F10 N80
M1006 A0 B10 L100 C43 D10 M60 E39 F10 N80
M1006 A0 B10 L100 C0 D10 M60 E0 F10 N80
M1006 A0 B10 L100 C41 D10 M80 E41 F10 N80
M1006 A0 B10 L100 C44 D10 M80 E44 F10 N80
M1006 A0 B10 L100 C49 D10 M80 E49 F10 N80
M1006 A0 B10 L100 C0 D10 M80 E0 F10 N80
M1006 A44 B10 L100 C48 D10 M60 E39 F10 N80
M1006 A0 B10 L100 C0 D10 M60 E0 F10 N80
M1006 A0 B10 L100 C44 D10 M80 E39 F10 N80
M1006 A0 B10 L100 C0 D10 M60 E0 F10 N80
M1006 A43 B10 L100 C46 D10 M60 E39 F10 N80
M1006 W
M18 
;=====start printer sound ===================

;=====avoid end stop =================
G91
G380 S2 Z40 F1200
G380 S3 Z-15 F1200
G90

;===== reset machine status =================
;M290 X39 Y39 Z8
M204 S6000

M630 S0 P0
G91
M17 Z0.3 ; lower the z-motor current

G90
M17 X0.65 Y1.2 Z0.6 ; reset motor current to default
M960 S5 P1 ; turn on logo lamp
G90
M220 S100 ;Reset Feedrate
M221 S100 ;Reset Flowrate
M73.2   R1.0 ;Reset left time magnitude
;M211 X0 Y0 Z0 ; turn off soft endstop to prevent protential logic problem

;====== cog noise reduction=================
M982.2 S1 ; turn on cog noise reduction

M1002 gcode_claim_action : 13

G28 X
G91
G1 Z5 F1200
G90
G0 X128 F30000
G0 Y254 F3000
G91
G1 Z-5 F1200

M109 S25 H140

M17 E0.3
M83
G1 E10 F1200
G1 E-0.5 F30
M17 D

G28 Z P0 T140; home z with low precision,permit 300deg temperature
M104 S220

M1002 judge_flag build_plate_detect_flag
M622 S1
  G39.4
  G90
  G1 Z5 F1200
M623

;M400
;M73 P1.717

;===== prepare print temperature and material ==========
M1002 gcode_claim_action : 24

M400
;G392 S1
M211 X0 Y0 Z0 ;turn off soft endstop
M975 S1 ; turn on

G90
G1 X-28.5 F30000
G1 X-48.2 F3000

M620 M ;enable remap
M620 S0A   ; switch material if AMS exist
    M1002 gcode_claim_action : 4
    M400
    M1002 set_filament_type:UNKNOWN
    M109 S220
    M104 S250
    M400
    T0
    G1 X-48.2 F3000
    M400

    M620.1 E F523.843 T240
    M109 S250 ;set nozzle to common flush temp
    M106 P1 S0
    G92 E0
    G1 E50 F200
    M400
    M1002 set_filament_type:PLA
M621 S0A

M109 S240 H300
G92 E0
G1 E50 F200 ; lower extrusion speed to avoid clog
M400
M106 P1 S178
G92 E0
G1 E5 F200
M104 S220
G92 E0
M73 P7 R17
G1 E-0.5 F300

G1 X-28.5 F30000
M73 P9 R17
G1 X-48.2 F3000
M73 P10 R17
G1 X-28.5 F30000 ;wipe and shake
G1 X-48.2 F3000
G1 X-28.5 F30000 ;wipe and shake
G1 X-48.2 F3000

;G392 S0

M400
M106 P1 S0
;===== prepare print temperature and material end =====

;M400
;M73 P1.717

;===== auto extrude cali start =========================
M975 S1
;G392 S1

G90
M83
T1000
G1 X-48.2 Y0 Z10 F10000
M400
M1002 set_filament_type:UNKNOWN

M412 S1 ;  ===turn on  filament runout detection===
M400 P10
M620.3 W1; === turn on filament tangle detection===
M400 S2

M1002 set_filament_type:PLA

;M1002 set_flag extrude_cali_flag=1
M1002 judge_flag extrude_cali_flag

M622 J1
    M1002 gcode_claim_action : 8

    M109 S220
    G1 E10 F377.08
    M983 F6.28466 A0.3 H0.4; cali dynamic extrusion compensation

    M106 P1 S255
    M400 S5
    G1 X-28.5 F18000
    G1 X-48.2 F3000
    G1 X-28.5 F18000 ;wipe and shake
    G1 X-48.2 F3000
M73 P11 R16
    G1 X-28.5 F12000 ;wipe and shake
    G1 X-48.2 F3000
    M400
    M106 P1 S0

    M1002 judge_last_extrude_cali_success
    M622 J0
        M983 F6.28466 A0.3 H0.4; cali dynamic extrusion compensation
        M106 P1 S255
        M400 S5
        G1 X-28.5 F18000
        G1 X-48.2 F3000
        G1 X-28.5 F18000 ;wipe and shake
M73 P12 R16
        G1 X-48.2 F3000
        G1 X-28.5 F12000 ;wipe and shake
        M400
        M106 P1 S0
    M623
    
    G1 X-48.2 F3000
    M400
    M984 A0.1 E1 S1 F6.28466 H0.4
    M106 P1 S178
    M400 S7
    G1 X-28.5 F18000
    G1 X-48.2 F3000
    G1 X-28.5 F18000 ;wipe and shake
    G1 X-48.2 F3000
    G1 X-28.5 F12000 ;wipe and shake
    G1 X-48.2 F3000
    M400
    M106 P1 S0
M623 ; end of "draw extrinsic para cali paint"

;G392 S0
;===== auto extrude cali end ========================

;M400
;M73 P1.717

M104 S170 ; prepare to wipe nozzle
M106 S255 ; turn on fan

;===== mech mode fast check start =====================
M1002 gcode_claim_action : 3

G1 X128 Y128 F20000
G1 Z5 F1200
M400 P200
M970.3 Q1 A5 K0 O3
M974 Q1 S2 P0

M970.2 Q1 K1 W58 Z0.1
M974 S2

G1 X128 Y128 F20000
G1 Z5 F1200
M400 P200
M970.3 Q0 A10 K0 O1
M974 Q0 S2 P0

M970.2 Q0 K1 W78 Z0.1
M974 S2

M975 S1
G1 F30000
G1 X0 Y5
G28 X ; re-home XY

M73 P13 R16
G1 Z4 F1200

;===== mech mode fast check end =======================

;M400
;M73 P1.717

;===== wipe nozzle ===============================
M1002 gcode_claim_action : 14

M975 S1
M106 S255 ; turn on fan (G28 has turn off fan)
M211 S; push soft endstop status
M211 X0 Y0 Z0 ;turn off Z axis endstop

;===== remove waste by touching start =====

M104 S170 ; set temp down to heatbed acceptable

M83
G1 E-1 F500
G90
M83

M109 S170
G0 X108 Y-0.5 F30000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X110 F10000
G380 S3 Z-5 F1200
M73 P35 R12
G1 Z2 F1200
G1 X112 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X114 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X116 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X118 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X120 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X122 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X124 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X126 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X128 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X130 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X132 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X134 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X136 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X138 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X140 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X142 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X144 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X146 F10000
G380 S3 Z-5 F1200
G1 Z2 F1200
G1 X148 F10000
G380 S3 Z-5 F1200

G1 Z5 F30000
;===== remove waste by touching end =====

G1 Z10 F1200
G0 X118 Y261 F30000
G1 Z5 F1200
M109 S170

G28 Z P0 T300; home z with low precision,permit 300deg temperature
G29.2 S0 ; turn off ABL
M104 S140 ; prepare to abl
G0 Z5 F20000

G0 X128 Y261 F20000  ; move to exposed steel surface
G0 Z-1.01 F1200      ; stop the nozzle

G91
G2 I1 J0 X2 Y0 F2000.1
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
M73 P36 R12
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5

G90
G1 Z10 F1200

;===== brush material wipe nozzle =====

G90
G1 Y250 F30000
G1 X55
G1 Z1.300 F1200
G1 Y262.5 F6000
G91
G1 X-35 F30000
G1 Y-0.5
G1 X45
G1 Y-0.5
G1 X-45
G1 Y-0.5
G1 X45
G1 Y-0.5
G1 X-45
G1 Y-0.5
G1 X45
G1 Z5.000 F1200

G90
G1 X30 Y250.000 F30000
G1 Z1.300 F1200
G1 Y262.5 F6000
G91
G1 X35 F30000
G1 Y-0.5
G1 X-45
G1 Y-0.5
G1 X45
G1 Y-0.5
G1 X-45
G1 Y-0.5
G1 X45
G1 Y-0.5
G1 X-45
G1 Z10.000 F1200

;===== brush material wipe nozzle end =====

G90
;G0 X128 Y261 F20000  ; move to exposed steel surface
G1 Y250 F30000
G1 X138
G1 Y261
G0 Z-1.01 F1200      ; stop the nozzle

G91
G2 I1 J0 X2 Y0 F2000.1
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5
G2 I1 J0 X2
G2 I-0.75 J0 X-1.5

M109 S140
M106 S255 ; turn on fan (G28 has turn off fan)

M211 R; pop softend status

;===== wipe nozzle end ================================

;M400
;M73 P1.717

;===== bed leveling ==================================
M1002 judge_flag g29_before_print_flag

G90
G1 Z5 F1200
G1 X0 Y0 F30000
G29.2 S1 ; turn on ABL

M190 S65; ensure bed temp
M109 S140
M106 S0 ; turn off fan , too noisy

M622 J1
    M1002 gcode_claim_action : 1
    G29 A1 X103 Y105.5 I50 J45
    M400
    M500 ; save cali data
M623
;===== bed leveling end ================================

;===== home after wipe mouth============================
M1002 judge_flag g29_before_print_flag
M622 J0

    M1002 gcode_claim_action : 13
    G28

M623

;===== home after wipe mouth end =======================

;M400
;M73 P1.717

G1 X108.000 Y-0.500 F30000
G1 Z0.300 F1200
M400
G2814 Z0.32

M104 S220 ; prepare to print

;===== nozzle load line ===============================
;G90
;M83
;G1 Z5 F1200
;G1 X88 Y-0.5 F20000
;G1 Z0.3 F1200

;M109 S220

;G1 E2 F300
;G1 X168 E4.989 F6000
;G1 Z1 F1200
;===== nozzle load line end ===========================

;===== extrude cali test ===============================

M400
    M900 S
    M900 C
    G90
    M83

    M109 S220
    G0 X128 E8  F904.991
    G0 X133 E.3742  F1508.32
    G0 X138 E.3742  F6033.27
    G0 X143 E.3742  F1508.32
    G0 X148 E.3742  F6033.27
    G0 X153 E.3742  F1508.32
    G91
    G1 X1 Z-0.300
    G1 X4
    G1 Z1 F1200
    G90
    M400

M900 R

M1002 judge_flag extrude_cali_flag
M622 J1
    G90
    G1 X108.000 Y1.000 F30000
    G91
    G1 Z-0.700 F1200
    G90
    M83
    G0 X128 E10  F904.991
    G0 X133 E.3742  F1508.32
    G0 X138 E.3742  F6033.27
    G0 X143 E.3742  F1508.32
    G0 X148 E.3742  F6033.27
    G0 X153 E.3742  F1508.32
    G91
    G1 X1 Z-0.300
    G1 X4
    G1 Z1 F1200
    G90
    M400
M623

G1 Z0.2

;M400
;M73 P1.717

;========turn off light and wait extrude temperature =============
M1002 gcode_claim_action : 0
M400

;===== for Textured PEI Plate , lower the nozzle as the nozzle was touching topmost of the texture when homing ==
;curr_bed_type=Textured PEI Plate

G29.1 Z-0.02 ; for Textured PEI Plate


M960 S1 P0 ; turn off laser
M960 S2 P0 ; turn off laser
M106 S0 ; turn off fan
M106 P2 S0 ; turn off big fan
M106 P3 S0 ; turn off chamber fan

M975 S1 ; turn on mech mode supression
G90
M83
T1000

M211 X0 Y0 Z0 ;turn off soft endstop
;G392 S1 ; turn on clog detection
M1007 S1 ; turn on mass estimation
G29.4
; MACHINE_START_GCODE_END
; filament start gcode
M106 P3 S200


;VT0
G90
G21
M83 ; use relative distances for extrusion
M981 S1 P20000 ;open spaghetti detector
; CHANGE_LAYER
; Z_HEIGHT: 0.2
; LAYER_HEIGHT: 0.2
G1 E-.8 F1800
; layer num/total_layer_count: 1/50
; update layer progress
M73 L1
M991 S0 P0 ;notify layer change
M106 S0
; OBJECT_ID: 97
G1 X142.726 Y136.071 F42000
M204 S6000
G1 Z.4
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.5
M73 P37 R12
G1 F3000
M204 S500
G1 X142.782 Y136.051 E.00222
G1 X142.782 Y106.282 E1.10878
G1 X152.218 Y106.282 E.35145
G1 X152.218 Y135.315 E1.08138
G1 X147.461 Y144.829 E.39615
G1 X128 Y149.694 E.74717
G1 X108.539 Y144.829 E.74717
G1 X103.782 Y135.315 E.39615
G1 X103.782 Y106.282 E1.08138
G1 X113.218 Y106.282 E.35145
G1 X113.218 Y136.051 E1.10878
G1 X128 Y141.33 E.58464
G1 X142.669 Y136.091 E.58018
M204 S6000
G1 X142.325 Y135.729 F42000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X142.325 Y105.825 E1.11381
G1 X152.675 Y105.825 E.3855
G1 X152.675 Y135.423 E1.10242
G1 X147.776 Y145.221 E.408
G1 X128 Y150.165 E.75926
G1 X108.224 Y145.221 E.75926
G1 X103.325 Y135.423 E.408
G1 X103.325 Y105.825 E1.10242
G1 X113.675 Y105.825 E.3855
G1 X113.675 Y135.729 E1.11381
G1 X128 Y140.845 E.56656
G1 X142.268 Y135.749 E.56432
; WIPE_START
M73 P37 R11
G1 X142.272 Y133.749 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G17
G3 Z.6 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z0.6
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X152.035 Y107.391 F42000
G1 Z.2
G1 E.8 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.50118
G1 F6300
M204 S500
G1 X151.314 Y106.671 E.03807
G1 X150.666 Y106.671 E.0242
G1 X151.829 Y107.834 E.06143
G1 X151.829 Y108.482 E.0242
G1 X150.018 Y106.671 E.09565
G1 X149.37 Y106.671 E.0242
M73 P38 R11
G1 X151.829 Y109.13 E.12988
G1 X151.829 Y109.778 E.0242
G1 X148.722 Y106.671 E.1641
G1 X148.074 Y106.671 E.0242
G1 X151.829 Y110.426 E.19833
G1 X151.829 Y111.074 E.0242
G1 X147.426 Y106.671 E.23255
G1 X146.778 Y106.671 E.0242
G1 X151.829 Y111.722 E.26678
G1 X151.829 Y112.37 E.0242
G1 X146.13 Y106.671 E.301
G1 X145.482 Y106.671 E.0242
G1 X151.829 Y113.018 E.33523
G1 X151.829 Y113.666 E.0242
G1 X144.834 Y106.671 E.36945
G1 X144.185 Y106.671 E.0242
G1 X151.829 Y114.315 E.40368
G1 X151.829 Y114.963 E.0242
G1 X143.537 Y106.671 E.4379
G1 X143.171 Y106.671 E.0137
G1 X143.171 Y106.952 E.0105
G1 X151.829 Y115.611 E.45727
G1 X151.829 Y116.259 E.0242
G1 X143.171 Y107.6 E.45727
G1 X143.171 Y108.248 E.0242
G1 X151.829 Y116.907 E.45727
G1 X151.829 Y117.555 E.0242
G1 X143.171 Y108.896 E.45727
G1 X143.171 Y109.544 E.0242
G1 X151.829 Y118.203 E.45727
G1 X151.829 Y118.851 E.0242
G1 X143.171 Y110.192 E.45727
G1 X143.171 Y110.84 E.0242
G1 X151.829 Y119.499 E.45727
G1 X151.829 Y120.147 E.0242
G1 X143.171 Y111.488 E.45727
G1 X143.171 Y112.136 E.0242
G1 X151.829 Y120.795 E.45727
G1 X151.829 Y121.443 E.0242
G1 X143.171 Y112.785 E.45727
G1 X143.171 Y113.433 E.0242
G1 X151.829 Y122.091 E.45727
G1 X151.829 Y122.74 E.0242
G1 X143.171 Y114.081 E.45727
G1 X143.171 Y114.729 E.0242
G1 X151.829 Y123.388 E.45727
G1 X151.829 Y124.036 E.0242
G1 X143.171 Y115.377 E.45727
G1 X143.171 Y116.025 E.0242
G1 X151.829 Y124.684 E.45727
G1 X151.829 Y125.332 E.0242
G1 X143.171 Y116.673 E.45727
G1 X143.171 Y117.321 E.0242
G1 X151.829 Y125.98 E.45727
G1 X151.829 Y126.628 E.0242
G1 X143.171 Y117.969 E.45727
G1 X143.171 Y118.617 E.0242
G1 X151.829 Y127.276 E.45727
G1 X151.829 Y127.924 E.0242
G1 X143.171 Y119.265 E.45727
G1 X143.171 Y119.913 E.0242
G1 X151.829 Y128.572 E.45727
G1 X151.829 Y129.22 E.0242
M73 P39 R11
G1 X143.171 Y120.561 E.45727
G1 X143.171 Y121.21 E.0242
G1 X151.829 Y129.868 E.45727
G1 X151.829 Y130.516 E.0242
G1 X143.171 Y121.858 E.45728
G1 X143.171 Y122.506 E.0242
G1 X151.829 Y131.165 E.45727
G1 X151.829 Y131.813 E.0242
G1 X143.171 Y123.154 E.45727
G1 X143.171 Y123.802 E.0242
G1 X151.829 Y132.461 E.45728
G1 X151.829 Y133.109 E.0242
G1 X143.171 Y124.45 E.45728
G1 X143.171 Y125.098 E.0242
G1 X151.829 Y133.757 E.45727
G1 X151.829 Y134.405 E.0242
G1 X143.171 Y125.746 E.45727
G1 X143.171 Y126.394 E.0242
G1 X151.829 Y135.053 E.45728
G1 X151.829 Y135.224 E.00637
G1 X151.67 Y135.542 E.01329
G1 X143.171 Y127.042 E.44887
G1 X143.171 Y127.69 E.0242
G1 X151.454 Y135.974 E.43746
G1 X151.238 Y136.406 E.01804
G1 X143.171 Y128.338 E.42605
G1 X143.171 Y128.986 E.0242
G1 X151.022 Y136.838 E.41465
G1 X150.806 Y137.27 E.01804
G1 X143.171 Y129.635 E.40324
G1 X143.171 Y130.283 E.0242
G1 X150.59 Y137.702 E.39183
G1 X150.374 Y138.134 E.01804
G1 X143.171 Y130.931 E.38042
G1 X143.171 Y131.579 E.0242
G1 X150.158 Y138.566 E.36901
G1 X149.942 Y138.998 E.01804
G1 X143.171 Y132.227 E.3576
G1 X143.171 Y132.875 E.0242
G1 X149.726 Y139.43 E.3462
G1 X149.51 Y139.862 E.01804
G1 X143.171 Y133.523 E.33479
G1 X143.171 Y134.171 E.0242
G1 X149.294 Y140.295 E.32338
G1 X149.078 Y140.727 E.01804
G1 X143.171 Y134.819 E.31197
G1 X143.171 Y135.467 E.0242
G1 X148.862 Y141.159 E.30056
G1 X148.646 Y141.591 E.01804
G1 X143.171 Y136.115 E.28915
G1 X143.171 Y136.325 E.00783
G1 X142.847 Y136.44 E.01281
G1 X148.43 Y142.023 E.29481
G1 X148.214 Y142.455 E.01804
G1 X142.37 Y136.611 E.30862
G1 X141.892 Y136.781 E.01894
G1 X147.998 Y142.887 E.32243
G1 X147.782 Y143.319 E.01804
G1 X141.415 Y136.952 E.33624
G1 X140.937 Y137.122 E.01894
G1 X147.566 Y143.751 E.35005
G1 X147.35 Y144.183 E.01804
G1 X140.46 Y137.293 E.36386
G1 X139.982 Y137.464 E.01894
G1 X147.05 Y144.531 E.37323
G1 X146.531 Y144.661 E.01996
G1 X139.505 Y137.634 E.37107
G1 X139.027 Y137.805 E.01894
G1 X146.013 Y144.79 E.36891
G1 X145.494 Y144.92 E.01996
G1 X138.55 Y137.975 E.36675
G1 X138.072 Y138.146 E.01894
G1 X144.976 Y145.049 E.36458
G1 X144.457 Y145.179 E.01996
M73 P40 R11
G1 X137.595 Y138.316 E.36242
G1 X137.117 Y138.487 E.01894
G1 X143.939 Y145.309 E.36026
G1 X143.42 Y145.438 E.01996
G1 X136.64 Y138.657 E.3581
G1 X136.162 Y138.828 E.01894
G1 X142.902 Y145.568 E.35594
G1 X142.384 Y145.698 E.01996
G1 X135.685 Y138.999 E.35378
G1 X135.207 Y139.169 E.01894
G1 X141.865 Y145.827 E.35161
G1 X141.347 Y145.957 E.01996
G1 X134.729 Y139.34 E.34945
G1 X134.252 Y139.51 E.01894
G1 X140.828 Y146.086 E.34729
G1 X140.31 Y146.216 E.01996
G1 X133.774 Y139.681 E.34513
G1 X133.297 Y139.851 E.01894
G1 X139.791 Y146.346 E.34297
G1 X139.273 Y146.475 E.01996
G1 X132.819 Y140.022 E.34081
G1 X132.342 Y140.192 E.01894
G1 X138.754 Y146.605 E.33864
G1 X138.236 Y146.734 E.01996
G1 X131.864 Y140.363 E.33648
G1 X131.387 Y140.533 E.01894
G1 X137.717 Y146.864 E.33432
G1 X137.199 Y146.994 E.01996
G1 X130.909 Y140.704 E.33216
G1 X130.432 Y140.875 E.01894
G1 X136.68 Y147.123 E.33
G1 X136.162 Y147.253 E.01996
G1 X129.954 Y141.045 E.32784
G1 X129.477 Y141.216 E.01894
G1 X135.644 Y147.383 E.32567
G1 X135.125 Y147.512 E.01996
G1 X128.999 Y141.386 E.32351
G1 X128.522 Y141.557 E.01894
G1 X134.607 Y147.642 E.32135
G1 X134.088 Y147.771 E.01996
G1 X128.044 Y141.727 E.31919
G1 X128 Y141.743 E.00175
G1 X127.085 Y141.416 E.03629
G1 X133.57 Y147.901 E.34247
G1 X133.051 Y148.031 E.01996
G1 X126.077 Y141.056 E.36832
G1 X125.069 Y140.696 E.03997
G1 X132.533 Y148.16 E.39418
G1 X132.014 Y148.29 E.01996
G1 X124.06 Y140.336 E.42004
G1 X123.052 Y139.976 E.03997
G1 X131.496 Y148.419 E.4459
G1 X130.977 Y148.549 E.01996
G1 X122.044 Y139.616 E.47176
G1 X121.036 Y139.256 E.03997
G1 X130.459 Y148.679 E.49762
G1 X129.94 Y148.808 E.01996
G1 X120.028 Y138.896 E.52348
G1 X119.02 Y138.536 E.03997
G1 X129.422 Y148.938 E.54934
G1 X128.904 Y149.068 E.01996
G1 X118.012 Y138.176 E.5752
G1 X117.004 Y137.816 E.03997
G1 X128.385 Y149.197 E.60106
G1 X128 Y149.293 E.01482
G1 X127.778 Y149.238 E.00856
G1 X115.995 Y137.456 E.62222
G1 X114.987 Y137.096 E.03997
G1 X126.914 Y149.022 E.62982
G1 X126.049 Y148.806 E.03326
G1 X113.639 Y136.396 E.65537
; WIPE_START
G1 X115.054 Y137.81 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X114.55 Y130.194 Z.6 F42000
G1 X113.035 Y107.276 Z.6
G1 Z.2
G1 E.8 F1800
G1 F6300
M204 S500
G1 X112.43 Y106.671 E.03197
M73 P41 R11
G1 X111.782 Y106.671 E.0242
G1 X112.829 Y107.718 E.05534
G1 X112.829 Y108.366 E.0242
G1 X111.134 Y106.671 E.08956
G1 X110.485 Y106.671 E.0242
G1 X112.829 Y109.015 E.12379
G1 X112.829 Y109.663 E.0242
G1 X109.837 Y106.671 E.15801
G1 X109.189 Y106.671 E.0242
G1 X112.829 Y110.311 E.19224
G1 X112.829 Y110.959 E.0242
G1 X108.541 Y106.671 E.22646
G1 X107.893 Y106.671 E.0242
G1 X112.829 Y111.607 E.26069
G1 X112.829 Y112.255 E.0242
G1 X107.245 Y106.671 E.29491
G1 X106.597 Y106.671 E.0242
G1 X112.829 Y112.903 E.32914
G1 X112.829 Y113.551 E.0242
G1 X105.949 Y106.671 E.36336
G1 X105.301 Y106.671 E.0242
G1 X112.829 Y114.199 E.39759
G1 X112.829 Y114.847 E.0242
G1 X104.653 Y106.671 E.43181
G1 X104.171 Y106.671 E.01801
G1 X104.171 Y106.836 E.0062
G1 X112.829 Y115.495 E.45727
G1 X112.829 Y116.143 E.0242
G1 X104.171 Y107.485 E.45727
G1 X104.171 Y108.133 E.0242
G1 X112.829 Y116.791 E.45727
G1 X112.829 Y117.44 E.0242
G1 X104.171 Y108.781 E.45727
G1 X104.171 Y109.429 E.0242
G1 X112.829 Y118.088 E.45727
G1 X112.829 Y118.736 E.0242
G1 X104.171 Y110.077 E.45727
G1 X104.171 Y110.725 E.0242
G1 X112.829 Y119.384 E.45727
G1 X112.829 Y120.032 E.0242
G1 X104.171 Y111.373 E.45727
G1 X104.171 Y112.021 E.0242
G1 X112.829 Y120.68 E.45727
G1 X112.829 Y121.328 E.0242
G1 X104.171 Y112.669 E.45727
G1 X104.171 Y113.317 E.0242
G1 X112.829 Y121.976 E.45727
G1 X112.829 Y122.624 E.0242
G1 X104.171 Y113.965 E.45727
G1 X104.171 Y114.613 E.0242
G1 X112.829 Y123.272 E.45727
G1 X112.829 Y123.92 E.0242
G1 X104.171 Y115.261 E.45727
G1 X104.171 Y115.91 E.0242
G1 X112.829 Y124.568 E.45727
G1 X112.829 Y125.216 E.0242
G1 X104.171 Y116.558 E.45727
G1 X104.171 Y117.206 E.0242
G1 X112.829 Y125.865 E.45727
G1 X112.829 Y126.513 E.0242
G1 X104.171 Y117.854 E.45727
G1 X104.171 Y118.502 E.0242
G1 X112.829 Y127.161 E.45727
G1 X112.829 Y127.809 E.0242
G1 X104.171 Y119.15 E.45727
G1 X104.171 Y119.798 E.0242
G1 X112.829 Y128.457 E.45727
G1 X112.829 Y129.105 E.0242
G1 X104.171 Y120.446 E.45727
G1 X104.171 Y121.094 E.0242
G1 X112.829 Y129.753 E.45727
G1 X112.829 Y130.401 E.0242
G1 X104.171 Y121.742 E.45727
G1 X104.171 Y122.39 E.0242
G1 X112.829 Y131.049 E.45727
G1 X112.829 Y131.697 E.0242
G1 X104.171 Y123.038 E.45727
G1 X104.171 Y123.687 E.0242
G1 X112.829 Y132.345 E.45727
G1 X112.829 Y132.993 E.0242
G1 X104.171 Y124.335 E.45727
G1 X104.171 Y124.983 E.0242
G1 X112.829 Y133.642 E.45727
G1 X112.829 Y134.29 E.0242
M73 P42 R11
G1 X104.171 Y125.631 E.45727
G1 X104.171 Y126.279 E.0242
G1 X112.829 Y134.938 E.45727
G1 X112.829 Y135.586 E.0242
G1 X104.171 Y126.927 E.45727
G1 X104.171 Y127.575 E.0242
G1 X125.185 Y148.59 E1.10979
G1 X124.321 Y148.374 E.03326
G1 X104.171 Y128.223 E1.06416
G1 X104.171 Y128.871 E.0242
G1 X123.457 Y148.158 E1.01853
G1 X122.593 Y147.942 E.03326
G1 X104.171 Y129.519 E.97289
G1 X104.171 Y130.167 E.0242
G1 X121.729 Y147.726 E.92726
G1 X120.865 Y147.51 E.03326
G1 X104.171 Y130.815 E.88163
G1 X104.171 Y131.463 E.0242
G1 X120.001 Y147.294 E.83599
G1 X119.137 Y147.078 E.03326
G1 X104.171 Y132.112 E.79036
G1 X104.171 Y132.76 E.0242
G1 X118.273 Y146.862 E.74473
G1 X117.408 Y146.646 E.03326
G1 X104.171 Y133.408 E.69909
G1 X104.171 Y134.056 E.0242
G1 X116.544 Y146.429 E.65346
G1 X115.68 Y146.213 E.03326
G1 X104.171 Y134.704 E.60783
G1 X104.171 Y135.224 E.01941
G1 X104.299 Y135.48 E.01071
G1 X114.816 Y145.997 E.55542
G1 X113.952 Y145.781 E.03326
G1 X104.947 Y136.776 E.47556
G1 X105.595 Y138.072 E.05411
G1 X113.088 Y145.565 E.3957
G1 X112.224 Y145.349 E.03326
G1 X106.243 Y139.369 E.31584
M73 P42 R10
G1 X106.891 Y140.665 E.05411
G1 X111.36 Y145.133 E.23599
G1 X110.496 Y144.917 E.03326
G1 X107.539 Y141.961 E.15613
G1 X108.187 Y143.257 E.05411
G1 X109.914 Y144.984 E.0912
; CHANGE_LAYER
; Z_HEIGHT: 0.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6300
G1 X108.5 Y143.57 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 2/50
; update layer progress
M73 L2
M991 S0 P1 ;notify layer change
M106 S196.35
; open powerlost recovery
M1003 S1
; OBJECT_ID: 97
M204 S10000
G17
G3 Z.6 I.266 J1.188 P1  F42000
G1 X142.554 Y135.941 Z.6
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
M73 P43 R10
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z.8 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z0.8
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.766 Y135.943 F42000
G1 Z.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42104
G1 F15000
M204 S6000
G1 X152.065 Y126.644 E.4052
G1 X152.065 Y126.109 E.01648
G1 X142.935 Y135.238 E.39781
G1 X142.935 Y134.704 E.01648
G1 X152.065 Y125.574 E.39781
G1 X152.065 Y125.04 E.01648
G1 X142.935 Y134.169 E.39781
G1 X142.935 Y133.634 E.01648
G1 X152.065 Y124.505 E.39781
G1 X152.065 Y123.97 E.01648
G1 X142.935 Y133.099 E.39781
G1 X142.935 Y132.565 E.01648
G1 X152.065 Y123.435 E.39781
G1 X152.065 Y122.901 E.01648
G1 X142.935 Y132.03 E.39781
G1 X142.935 Y131.495 E.01648
G1 X152.065 Y122.366 E.39781
G1 X152.065 Y121.831 E.01648
G1 X142.935 Y130.96 E.39781
G1 X142.935 Y130.426 E.01648
G1 X152.065 Y121.296 E.39781
G1 X152.065 Y120.762 E.01648
G1 X142.935 Y129.891 E.39781
G1 X142.935 Y129.356 E.01648
G1 X152.065 Y120.227 E.39781
G1 X152.065 Y119.692 E.01648
G1 X142.935 Y128.821 E.39781
G1 X142.935 Y128.287 E.01648
G1 X152.065 Y119.157 E.39781
G1 X152.065 Y118.623 E.01648
G1 X142.935 Y127.752 E.39781
G1 X142.935 Y127.217 E.01648
G1 X152.065 Y118.088 E.39781
G1 X152.065 Y117.553 E.01648
G1 X142.935 Y126.682 E.39781
G1 X142.935 Y126.148 E.01648
G1 X152.065 Y117.018 E.39781
G1 X152.065 Y116.484 E.01648
G1 X142.935 Y125.613 E.39781
G1 X142.935 Y125.078 E.01648
G1 X152.065 Y115.949 E.39781
G1 X152.065 Y115.414 E.01648
G1 X142.935 Y124.544 E.39781
G1 X142.935 Y124.009 E.01648
G1 X152.065 Y114.879 E.39781
G1 X152.065 Y114.345 E.01648
G1 X142.935 Y123.474 E.39781
G1 X142.935 Y122.939 E.01648
G1 X152.065 Y113.81 E.39781
G1 X152.065 Y113.275 E.01648
G1 X142.935 Y122.405 E.39781
G1 X142.935 Y121.87 E.01648
G1 X152.065 Y112.74 E.39781
G1 X152.065 Y112.206 E.01648
G1 X142.935 Y121.335 E.39781
G1 X142.935 Y120.8 E.01648
G1 X152.065 Y111.671 E.39781
G1 X152.065 Y111.136 E.01648
G1 X142.935 Y120.266 E.39781
G1 X142.935 Y119.731 E.01648
G1 X152.065 Y110.602 E.39781
G1 X152.065 Y110.067 E.01648
G1 X142.935 Y119.196 E.39781
G1 X142.935 Y118.661 E.01648
G1 X152.065 Y109.532 E.39781
G1 X152.065 Y108.997 E.01648
G1 X142.935 Y118.127 E.39781
G1 X142.935 Y117.592 E.01648
G1 X152.065 Y108.463 E.39781
G1 X152.065 Y107.928 E.01648
G1 X142.935 Y117.057 E.39781
G1 X142.935 Y116.522 E.01648
G1 X152.065 Y107.393 E.39781
G1 X152.065 Y106.858 E.01648
G1 X142.935 Y115.988 E.39781
G1 X142.935 Y115.453 E.01648
G1 X151.953 Y106.435 E.39294
G1 X151.418 Y106.435 E.01648
G1 X142.935 Y114.918 E.36964
G1 X142.935 Y114.383 E.01648
G1 X150.883 Y106.435 E.34634
G1 X150.349 Y106.435 E.01648
G1 X142.935 Y113.849 E.32304
G1 X142.935 Y113.314 E.01648
G1 X149.814 Y106.435 E.29973
G1 X149.279 Y106.435 E.01648
G1 X142.935 Y112.779 E.27643
G1 X142.935 Y112.244 E.01648
G1 X148.744 Y106.435 E.25313
G1 X148.21 Y106.435 E.01648
G1 X142.935 Y111.71 E.22983
G1 X142.935 Y111.175 E.01648
G1 X147.675 Y106.435 E.20653
G1 X147.14 Y106.435 E.01648
G1 X142.935 Y110.64 E.18323
G1 X142.935 Y110.105 E.01648
G1 X146.605 Y106.435 E.15993
G1 X146.071 Y106.435 E.01648
G1 X142.935 Y109.571 E.13663
G1 X142.935 Y109.036 E.01648
G1 X145.536 Y106.435 E.11332
G1 X145.001 Y106.435 E.01648
G1 X142.935 Y108.501 E.09002
G1 X142.935 Y107.967 E.01648
G1 X144.467 Y106.435 E.06672
G1 X143.932 Y106.435 E.01648
G1 X142.935 Y107.432 E.04342
G1 X142.935 Y106.897 E.01648
G1 X143.567 Y106.266 E.02751
M204 S10000
G1 X146.442 Y145.1 F42000
G1 F15000
M204 S6000
G1 X147.866 Y143.676 E.06206
G1 X148.401 Y142.606 E.03684
G1 X145.962 Y145.045 E.10627
G1 X145.249 Y145.224 E.02264
G1 X148.936 Y141.537 E.16064
G1 X149.471 Y140.468 E.03684
G1 X144.536 Y145.402 E.21501
G1 X143.823 Y145.58 E.02264
G1 X150.005 Y139.398 E.26938
G1 X150.54 Y138.329 E.03684
G1 X143.11 Y145.758 E.32375
G1 X142.397 Y145.937 E.02264
G1 X151.075 Y137.259 E.37812
G1 X151.609 Y136.19 E.03684
G1 X141.684 Y146.115 E.43249
G1 X140.971 Y146.293 E.02264
G1 X152.065 Y135.2 E.48339
G1 X152.065 Y134.665 E.01648
G1 X140.258 Y146.471 E.51446
G1 X139.545 Y146.65 E.02264
G1 X152.065 Y134.13 E.54553
G1 X152.065 Y133.595 E.01648
G1 X138.832 Y146.828 E.5766
G1 X138.119 Y147.006 E.02264
M73 P44 R10
G1 X152.065 Y133.061 E.60767
G1 X152.065 Y132.526 E.01648
G1 X137.406 Y147.184 E.63873
G1 X136.693 Y147.363 E.02264
G1 X152.065 Y131.991 E.6698
G1 X152.065 Y131.456 E.01648
G1 X135.98 Y147.541 E.70087
G1 X135.267 Y147.719 E.02264
G1 X152.065 Y130.922 E.73194
G1 X152.065 Y130.387 E.01648
G1 X134.554 Y147.897 E.76301
G1 X133.841 Y148.076 E.02264
G1 X152.065 Y129.852 E.79408
G1 X152.065 Y129.317 E.01648
G1 X133.128 Y148.254 E.82514
G1 X132.415 Y148.432 E.02264
G1 X152.065 Y128.783 E.85621
G1 X152.065 Y128.248 E.01648
G1 X131.702 Y148.61 E.88728
G1 X130.989 Y148.789 E.02264
G1 X152.065 Y127.713 E.91835
G1 X152.065 Y127.179 E.01648
G1 X130.276 Y148.967 E.94942
G1 X129.563 Y149.145 E.02264
G1 X142.335 Y136.374 E.55651
G1 X141.503 Y136.671 E.02722
G1 X128.85 Y149.323 E.55134
G1 X128.137 Y149.502 E.02264
G1 X140.671 Y136.968 E.54616
G1 X139.839 Y137.265 E.02722
G1 X127.655 Y149.45 E.53095
G1 X127.227 Y149.343 E.01359
G1 X139.008 Y137.562 E.51334
G1 X138.176 Y137.859 E.02722
G1 X126.799 Y149.236 E.49574
G1 X126.371 Y149.129 E.01359
G1 X137.344 Y138.156 E.47813
G1 X136.512 Y138.453 E.02722
G1 X125.943 Y149.022 E.46053
G1 X125.516 Y148.915 E.01359
G1 X135.68 Y138.75 E.44292
G1 X134.848 Y139.047 E.02722
G1 X125.088 Y148.808 E.42532
G1 X124.66 Y148.701 E.01359
G1 X134.017 Y139.344 E.40771
G1 X133.185 Y139.641 E.02722
G1 X124.232 Y148.594 E.3901
G1 X123.805 Y148.487 E.01359
G1 X132.353 Y139.939 E.3725
G1 X131.521 Y140.236 E.02722
G1 X123.377 Y148.38 E.35489
G1 X122.949 Y148.273 E.01359
G1 X130.689 Y140.533 E.33729
G1 X129.858 Y140.83 E.02722
G1 X122.521 Y148.166 E.31968
G1 X122.093 Y148.059 E.01359
G1 X129.026 Y141.127 E.30208
G1 X128.194 Y141.424 E.02722
G1 X121.666 Y147.952 E.28447
G1 X121.238 Y147.845 E.01359
G1 X127.698 Y141.385 E.2815
G1 X127.304 Y141.245 E.01289
G1 X120.81 Y147.738 E.28297
G1 X120.382 Y147.631 E.01359
G1 X126.91 Y141.104 E.28444
G1 X126.516 Y140.963 E.01289
G1 X119.954 Y147.524 E.28591
G1 X119.527 Y147.418 E.01359
G1 X126.122 Y140.822 E.28738
G1 X125.728 Y140.682 E.01289
G1 X119.099 Y147.311 E.28885
G1 X118.671 Y147.204 E.01359
G1 X125.334 Y140.541 E.29033
G1 X124.94 Y140.4 E.01289
G1 X118.243 Y147.097 E.2918
G1 X117.815 Y146.99 E.01359
G1 X124.546 Y140.259 E.29327
G1 X124.152 Y140.119 E.01289
G1 X117.388 Y146.883 E.29474
G1 X116.96 Y146.776 E.01359
G1 X123.758 Y139.978 E.29621
G1 X123.364 Y139.837 E.01289
G1 X116.532 Y146.669 E.29768
G1 X116.104 Y146.562 E.01359
G1 X122.97 Y139.697 E.29916
G1 X122.576 Y139.556 E.01289
G1 X115.676 Y146.455 E.30063
G1 X115.249 Y146.348 E.01359
G1 X122.182 Y139.415 E.3021
G1 X121.788 Y139.274 E.01289
G1 X114.821 Y146.241 E.30357
G1 X114.393 Y146.134 E.01359
G1 X121.394 Y139.134 E.30504
G1 X120.999 Y138.993 E.01289
G1 X113.965 Y146.027 E.30651
G1 X113.537 Y145.92 E.01359
G1 X120.605 Y138.852 E.30799
G1 X120.211 Y138.712 E.01289
G1 X113.11 Y145.813 E.30946
G1 X112.682 Y145.706 E.01359
G1 X119.817 Y138.571 E.31093
G1 X119.423 Y138.43 E.01289
G1 X112.254 Y145.599 E.3124
G1 X111.826 Y145.492 E.01359
G1 X119.029 Y138.289 E.31387
G1 X118.635 Y138.149 E.01289
G1 X111.398 Y145.386 E.31534
G1 X110.971 Y145.279 E.01359
G1 X118.241 Y138.008 E.31682
G1 X117.847 Y137.867 E.01289
G1 X110.543 Y145.172 E.31829
G1 X110.115 Y145.065 E.01359
G1 X117.453 Y137.726 E.31976
G1 X117.059 Y137.586 E.01289
G1 X109.687 Y144.958 E.32123
G1 X109.26 Y144.851 E.01359
G1 X116.665 Y137.445 E.3227
G1 X116.271 Y137.304 E.01289
G1 X108.832 Y144.744 E.32417
G1 X108.644 Y144.697 E.00596
G1 X108.544 Y144.497 E.0069
G1 X115.877 Y137.164 E.31954
G1 X115.483 Y137.023 E.01289
G1 X108.366 Y144.14 E.31014
G1 X108.188 Y143.784 E.01228
G1 X115.089 Y136.882 E.30073
G1 X114.695 Y136.741 E.01289
G1 X108.009 Y143.427 E.29133
G1 X107.831 Y143.071 E.01228
G1 X114.301 Y136.601 E.28193
G1 X113.907 Y136.46 E.01289
G1 X107.653 Y142.714 E.27253
G1 X107.475 Y142.358 E.01228
G1 X113.513 Y136.319 E.26313
G1 X113.119 Y136.179 E.01289
G1 X107.296 Y142.001 E.25372
G1 X107.118 Y141.645 E.01228
G1 X113.065 Y135.698 E.25912
G1 X113.065 Y135.163 E.01648
G1 X106.94 Y141.288 E.26689
G1 X106.762 Y140.932 E.01228
G1 X113.065 Y134.629 E.27465
G1 X113.065 Y134.094 E.01648
G1 X106.583 Y140.575 E.28242
G1 X106.405 Y140.219 E.01228
G1 X113.065 Y133.559 E.29019
G1 X113.065 Y133.024 E.01648
G1 X106.227 Y139.862 E.29795
G1 X106.049 Y139.506 E.01228
G1 X113.065 Y132.49 E.30572
G1 X113.065 Y131.955 E.01648
G1 X105.87 Y139.149 E.31349
G1 X105.692 Y138.793 E.01228
G1 X113.065 Y131.42 E.32126
G1 X113.065 Y130.886 E.01648
G1 X105.514 Y138.436 E.32902
G1 X105.336 Y138.08 E.01228
G1 X113.065 Y130.351 E.33679
G1 X113.065 Y129.816 E.01648
G1 X105.157 Y137.723 E.34456
G1 X104.979 Y137.367 E.01228
G1 X113.065 Y129.281 E.35232
G1 X113.065 Y128.747 E.01648
G1 X104.801 Y137.01 E.36009
G1 X104.623 Y136.654 E.01228
G1 X113.065 Y128.212 E.36786
G1 X113.065 Y127.677 E.01648
G1 X104.444 Y136.297 E.37563
G1 X104.266 Y135.941 E.01228
G1 X113.065 Y127.142 E.38339
G1 X113.065 Y126.608 E.01648
G1 X104.088 Y135.584 E.39116
G1 X103.935 Y135.279 E.01051
G1 X103.935 Y135.202 E.00237
G1 X113.065 Y126.073 E.39781
G1 X113.065 Y125.538 E.01648
G1 X103.935 Y134.667 E.39781
G1 X103.935 Y134.133 E.01648
G1 X113.065 Y125.003 E.39781
G1 X113.065 Y124.469 E.01648
G1 X103.935 Y133.598 E.39781
G1 X103.935 Y133.063 E.01648
G1 X113.065 Y123.934 E.39781
G1 X113.065 Y123.399 E.01648
G1 X103.935 Y132.528 E.39781
G1 X103.935 Y131.994 E.01648
G1 X113.065 Y122.864 E.39781
G1 X113.065 Y122.33 E.01648
G1 X103.935 Y131.459 E.39781
G1 X103.935 Y130.924 E.01648
G1 X113.065 Y121.795 E.39781
G1 X113.065 Y121.26 E.01648
G1 X103.935 Y130.39 E.39781
G1 X103.935 Y129.855 E.01648
G1 X113.065 Y120.725 E.39781
G1 X113.065 Y120.191 E.01648
G1 X103.935 Y129.32 E.39781
G1 X103.935 Y128.785 E.01648
G1 X113.065 Y119.656 E.39781
G1 X113.065 Y119.121 E.01648
G1 X103.935 Y128.251 E.39781
G1 X103.935 Y127.716 E.01648
G1 X113.065 Y118.586 E.39781
G1 X113.065 Y118.052 E.01648
G1 X103.935 Y127.181 E.39781
G1 X103.935 Y126.646 E.01648
G1 X113.065 Y117.517 E.39781
G1 X113.065 Y116.982 E.01648
G1 X103.935 Y126.112 E.39781
G1 X103.935 Y125.577 E.01648
G1 X113.065 Y116.447 E.39781
G1 X113.065 Y115.913 E.01648
G1 X103.935 Y125.042 E.39781
G1 X103.935 Y124.507 E.01648
G1 X113.065 Y115.378 E.39781
G1 X113.065 Y114.843 E.01648
G1 X103.935 Y123.973 E.39781
G1 X103.935 Y123.438 E.01648
G1 X113.065 Y114.309 E.39781
G1 X113.065 Y113.774 E.01648
M73 P45 R10
G1 X103.935 Y122.903 E.39781
G1 X103.935 Y122.368 E.01648
G1 X113.065 Y113.239 E.39781
G1 X113.065 Y112.704 E.01648
G1 X103.935 Y121.834 E.39781
G1 X103.935 Y121.299 E.01648
G1 X113.065 Y112.17 E.39781
G1 X113.065 Y111.635 E.01648
G1 X103.935 Y120.764 E.39781
G1 X103.935 Y120.229 E.01648
G1 X113.065 Y111.1 E.39781
G1 X113.065 Y110.565 E.01648
G1 X103.935 Y119.695 E.39781
G1 X103.935 Y119.16 E.01648
G1 X113.065 Y110.031 E.39781
G1 X113.065 Y109.496 E.01648
G1 X103.935 Y118.625 E.39781
G1 X103.935 Y118.09 E.01648
G1 X113.065 Y108.961 E.39781
G1 X113.065 Y108.426 E.01648
G1 X103.935 Y117.556 E.39781
G1 X103.935 Y117.021 E.01648
G1 X113.065 Y107.892 E.39781
G1 X113.065 Y107.357 E.01648
G1 X103.935 Y116.486 E.39781
G1 X103.935 Y115.951 E.01648
G1 X113.065 Y106.822 E.39781
G1 X113.065 Y106.435 E.01192
G1 X112.917 Y106.435 E.00456
G1 X103.935 Y115.417 E.39136
G1 X103.935 Y114.882 E.01648
G1 X112.382 Y106.435 E.36806
G1 X111.847 Y106.435 E.01648
G1 X103.935 Y114.347 E.34476
G1 X103.935 Y113.812 E.01648
G1 X111.312 Y106.435 E.32146
G1 X110.778 Y106.435 E.01648
G1 X103.935 Y113.278 E.29816
G1 X103.935 Y112.743 E.01648
G1 X110.243 Y106.435 E.27486
G1 X109.708 Y106.435 E.01648
G1 X103.935 Y112.208 E.25156
G1 X103.935 Y111.674 E.01648
G1 X109.174 Y106.435 E.22825
G1 X108.639 Y106.435 E.01648
G1 X103.935 Y111.139 E.20495
G1 X103.935 Y110.604 E.01648
G1 X108.104 Y106.435 E.18165
G1 X107.569 Y106.435 E.01648
G1 X103.935 Y110.069 E.15835
G1 X103.935 Y109.535 E.01648
G1 X107.035 Y106.435 E.13505
G1 X106.5 Y106.435 E.01648
G1 X103.935 Y109 E.11175
G1 X103.935 Y108.465 E.01648
G1 X105.965 Y106.435 E.08845
G1 X105.43 Y106.435 E.01648
G1 X103.935 Y107.93 E.06514
G1 X103.935 Y107.396 E.01648
G1 X104.896 Y106.435 E.04184
G1 X104.361 Y106.435 E.01648
G1 X103.766 Y107.031 E.02594
; CHANGE_LAYER
; Z_HEIGHT: 0.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X104.361 Y106.435 E-.31986
G1 X104.896 Y106.435 E-.20321
G1 X104.455 Y106.876 E-.23693
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 3/50
; update layer progress
M73 L3
M991 S0 P2 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z.8 I-.738 J.968 P1  F42000
G1 X142.554 Y135.941 Z.8
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z1 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z1
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    
      M400
      G90
      M83
      M204 S5000
      G0 Z2 F4000
      G0 X261 Y250 F20000
      M400 P200
      G39 S1
      G0 Z2 F4000
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X125.244 Y149.022 F42000
G1 Z.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42104
G1 F15000
M204 S6000
G1 X103.935 Y127.713 E.92853
G1 X103.935 Y128.248 E.01648
G1 X124.298 Y148.61 E.8873
G1 X123.585 Y148.432 E.02264
G1 X103.935 Y128.782 E.85624
G1 X103.935 Y129.317 E.01648
G1 X122.872 Y148.254 E.82517
G1 X122.159 Y148.076 E.02264
G1 X103.935 Y129.852 E.7941
G1 X103.935 Y130.387 E.01648
G1 X121.446 Y147.897 E.76303
G1 X120.733 Y147.719 E.02264
G1 X103.935 Y130.921 E.73196
G1 X103.935 Y131.456 E.01648
G1 X120.02 Y147.541 E.70089
G1 X119.307 Y147.363 E.02264
G1 X103.935 Y131.991 E.66983
G1 X103.935 Y132.526 E.01648
G1 X118.594 Y147.184 E.63876
G1 X117.881 Y147.006 E.02264
G1 X103.935 Y133.06 E.60769
G1 X103.935 Y133.595 E.01648
G1 X117.168 Y146.828 E.57662
G1 X116.455 Y146.65 E.02264
G1 X103.935 Y134.13 E.54555
G1 X103.935 Y134.665 E.01648
G1 X115.742 Y146.471 E.51448
G1 X115.029 Y146.293 E.02264
G1 X103.935 Y135.199 E.48342
G1 X103.935 Y135.279 E.00246
G1 X104.39 Y136.189 E.03134
G1 X114.316 Y146.115 E.43253
G1 X113.603 Y145.937 E.02264
M73 P46 R10
G1 X104.925 Y137.258 E.37816
G1 X105.46 Y138.328 E.03684
G1 X112.89 Y145.758 E.32379
G1 X112.177 Y145.58 E.02264
G1 X105.994 Y139.397 E.26942
G1 X106.529 Y140.467 E.03684
G1 X111.464 Y145.402 E.21505
G1 X110.751 Y145.224 E.02264
G1 X107.064 Y141.536 E.16068
G1 X107.599 Y142.606 E.03684
G1 X110.038 Y145.045 E.10631
G1 X109.325 Y144.867 E.02264
G1 X107.754 Y143.296 E.06848
M204 S10000
G1 X113.234 Y107.066 F42000
G1 F15000
M204 S6000
G1 X112.603 Y106.435 E.0275
G1 X112.069 Y106.435 E.01648
G1 X113.065 Y107.431 E.0434
G1 X113.065 Y107.966 E.01648
G1 X111.534 Y106.435 E.0667
G1 X110.999 Y106.435 E.01648
G1 X113.065 Y108.501 E.09001
G1 X113.065 Y109.036 E.01648
G1 X110.464 Y106.435 E.11331
G1 X109.93 Y106.435 E.01648
G1 X113.065 Y109.57 E.13661
G1 X113.065 Y110.105 E.01648
G1 X109.395 Y106.435 E.15991
G1 X108.86 Y106.435 E.01648
G1 X113.065 Y110.64 E.18321
G1 X113.065 Y111.175 E.01648
G1 X108.325 Y106.435 E.20651
G1 X107.791 Y106.435 E.01648
G1 X113.065 Y111.709 E.22981
G1 X113.065 Y112.244 E.01648
G1 X107.256 Y106.435 E.25311
G1 X106.721 Y106.435 E.01648
G1 X113.065 Y112.779 E.27642
G1 X113.065 Y113.314 E.01648
G1 X106.186 Y106.435 E.29972
G1 X105.652 Y106.435 E.01648
G1 X113.065 Y113.848 E.32302
G1 X113.065 Y114.383 E.01648
G1 X105.117 Y106.435 E.34632
G1 X104.582 Y106.435 E.01648
G1 X113.065 Y114.918 E.36962
G1 X113.065 Y115.453 E.01648
G1 X104.047 Y106.435 E.39292
G1 X103.935 Y106.435 E.00346
G1 X103.935 Y106.858 E.01302
G1 X113.065 Y115.987 E.39781
G1 X113.065 Y116.522 E.01648
G1 X103.935 Y107.393 E.39781
G1 X103.935 Y107.927 E.01648
G1 X113.065 Y117.057 E.39781
G1 X113.065 Y117.591 E.01648
G1 X103.935 Y108.462 E.39781
G1 X103.935 Y108.997 E.01648
G1 X113.065 Y118.126 E.39781
G1 X113.065 Y118.661 E.01648
G1 X103.935 Y109.532 E.39781
G1 X103.935 Y110.066 E.01648
G1 X113.065 Y119.196 E.39781
G1 X113.065 Y119.73 E.01648
G1 X103.935 Y110.601 E.39781
G1 X103.935 Y111.136 E.01648
G1 X113.065 Y120.265 E.39781
G1 X113.065 Y120.8 E.01648
G1 X103.935 Y111.671 E.39781
G1 X103.935 Y112.205 E.01648
G1 X113.065 Y121.335 E.39781
G1 X113.065 Y121.869 E.01648
G1 X103.935 Y112.74 E.39781
G1 X103.935 Y113.275 E.01648
G1 X113.065 Y122.404 E.39781
G1 X113.065 Y122.939 E.01648
G1 X103.935 Y113.81 E.39781
G1 X103.935 Y114.344 E.01648
G1 X113.065 Y123.474 E.39781
G1 X113.065 Y124.008 E.01648
G1 X103.935 Y114.879 E.39781
G1 X103.935 Y115.414 E.01648
G1 X113.065 Y124.543 E.39781
G1 X113.065 Y125.078 E.01648
G1 X103.935 Y115.949 E.39781
G1 X103.935 Y116.483 E.01648
G1 X113.065 Y125.613 E.39781
G1 X113.065 Y126.147 E.01648
G1 X103.935 Y117.018 E.39781
G1 X103.935 Y117.553 E.01648
G1 X113.065 Y126.682 E.39781
G1 X113.065 Y127.217 E.01648
G1 X103.935 Y118.087 E.39781
G1 X103.935 Y118.622 E.01648
G1 X113.065 Y127.752 E.39781
G1 X113.065 Y128.286 E.01648
G1 X103.935 Y119.157 E.39781
G1 X103.935 Y119.692 E.01648
G1 X113.065 Y128.821 E.39781
G1 X113.065 Y129.356 E.01648
G1 X103.935 Y120.226 E.39781
G1 X103.935 Y120.761 E.01648
G1 X113.065 Y129.891 E.39781
G1 X113.065 Y130.425 E.01648
G1 X103.935 Y121.296 E.39781
G1 X103.935 Y121.831 E.01648
G1 X113.065 Y130.96 E.39781
G1 X113.065 Y131.495 E.01648
G1 X103.935 Y122.365 E.39781
G1 X103.935 Y122.9 E.01648
G1 X113.065 Y132.03 E.39781
G1 X113.065 Y132.564 E.01648
G1 X103.935 Y123.435 E.39781
G1 X103.935 Y123.97 E.01648
G1 X113.065 Y133.099 E.39781
G1 X113.065 Y133.634 E.01648
G1 X103.935 Y124.504 E.39781
G1 X103.935 Y125.039 E.01648
G1 X113.065 Y134.168 E.39781
G1 X113.065 Y134.703 E.01648
G1 X103.935 Y125.574 E.39781
G1 X103.935 Y126.109 E.01648
G1 X113.065 Y135.238 E.39781
G1 X113.065 Y135.773 E.01648
G1 X103.935 Y126.643 E.39781
G1 X103.935 Y127.178 E.01648
G1 X125.724 Y148.967 E.94944
G1 X126.437 Y149.145 E.02264
G1 X113.666 Y136.374 E.55651
G1 X114.498 Y136.671 E.02722
G1 X127.15 Y149.323 E.55133
G1 X127.863 Y149.502 E.02264
G1 X115.329 Y136.968 E.54615
G1 X116.161 Y137.265 E.02722
G1 X128.346 Y149.449 E.53093
G1 X128.773 Y149.343 E.01359
G1 X116.993 Y137.562 E.51333
G1 X117.825 Y137.859 E.02722
G1 X129.201 Y149.236 E.49572
G1 X129.629 Y149.129 E.01359
G1 X118.657 Y138.156 E.47812
G1 X119.488 Y138.453 E.02722
G1 X130.057 Y149.022 E.46051
G1 X130.485 Y148.915 E.01359
G1 X120.32 Y138.75 E.44291
G1 X121.152 Y139.047 E.02722
G1 X130.912 Y148.808 E.4253
G1 X131.34 Y148.701 E.01359
G1 X121.984 Y139.345 E.4077
G1 X122.816 Y139.642 E.02722
G1 X131.768 Y148.594 E.39009
G1 X132.196 Y148.487 E.01359
G1 X123.648 Y139.939 E.37249
G1 X124.479 Y140.236 E.02722
G1 X132.624 Y148.38 E.35488
G1 X133.051 Y148.273 E.01359
G1 X125.311 Y140.533 E.33727
G1 X126.143 Y140.83 E.02722
G1 X133.479 Y148.166 E.31967
G1 X133.907 Y148.059 E.01359
G1 X126.975 Y141.127 E.30206
G1 X127.807 Y141.424 E.02722
G1 X134.335 Y147.952 E.28446
G1 X134.763 Y147.845 E.01359
G1 X128.302 Y141.385 E.2815
G1 X128.696 Y141.244 E.01289
G1 X135.19 Y147.738 E.28297
G1 X135.618 Y147.631 E.01359
G1 X129.09 Y141.104 E.28444
G1 X129.485 Y140.963 E.01289
G1 X136.046 Y147.524 E.28591
G1 X136.474 Y147.417 E.01359
G1 X129.879 Y140.822 E.28738
G1 X130.273 Y140.682 E.01289
G1 X136.902 Y147.311 E.28886
G1 X137.329 Y147.204 E.01359
G1 X130.667 Y140.541 E.29033
G1 X131.061 Y140.4 E.01289
G1 X137.757 Y147.097 E.2918
G1 X138.185 Y146.99 E.01359
G1 X131.455 Y140.259 E.29327
G1 X131.849 Y140.119 E.01289
G1 X138.613 Y146.883 E.29474
G1 X139.04 Y146.776 E.01359
G1 X132.243 Y139.978 E.29621
G1 X132.637 Y139.837 E.01289
G1 X139.468 Y146.669 E.29769
G1 X139.896 Y146.562 E.01359
G1 X133.031 Y139.696 E.29916
G1 X133.425 Y139.556 E.01289
G1 X140.324 Y146.455 E.30063
G1 X140.752 Y146.348 E.01359
G1 X133.819 Y139.415 E.3021
G1 X134.213 Y139.274 E.01289
G1 X141.179 Y146.241 E.30357
G1 X141.607 Y146.134 E.01359
G1 X134.607 Y139.134 E.30504
G1 X135.001 Y138.993 E.01289
G1 X142.035 Y146.027 E.30652
G1 X142.463 Y145.92 E.01359
G1 X135.395 Y138.852 E.30799
G1 X135.789 Y138.711 E.01289
G1 X142.891 Y145.813 E.30946
G1 X143.318 Y145.706 E.01359
G1 X136.183 Y138.571 E.31093
G1 X136.577 Y138.43 E.01289
G1 X143.746 Y145.599 E.3124
G1 X144.174 Y145.492 E.01359
G1 X136.971 Y138.289 E.31387
G1 X137.365 Y138.149 E.01289
G1 X144.602 Y145.385 E.31535
G1 X145.03 Y145.278 E.01359
G1 X137.759 Y138.008 E.31682
G1 X138.153 Y137.867 E.01289
G1 X145.457 Y145.172 E.31829
G1 X145.885 Y145.065 E.01359
G1 X138.547 Y137.726 E.31976
G1 X138.941 Y137.586 E.01289
G1 X146.313 Y144.958 E.32123
G1 X146.741 Y144.851 E.01359
G1 X139.335 Y137.445 E.3227
G1 X139.729 Y137.304 E.01289
G1 X147.169 Y144.744 E.32418
M73 P47 R10
G1 X147.356 Y144.697 E.00595
G1 X147.456 Y144.496 E.00691
G1 X140.123 Y137.163 E.31953
G1 X140.517 Y137.023 E.01289
G1 X147.634 Y144.14 E.31013
G1 X147.813 Y143.783 E.01228
G1 X140.911 Y136.882 E.30073
G1 X141.305 Y136.741 E.01289
G1 X147.991 Y143.427 E.29133
G1 X148.169 Y143.07 E.01228
G1 X141.699 Y136.601 E.28192
G1 X142.093 Y136.46 E.01289
G1 X148.347 Y142.714 E.27252
G1 X148.526 Y142.357 E.01228
G1 X142.487 Y136.319 E.26312
G1 X142.881 Y136.178 E.01289
G1 X148.704 Y142.001 E.25372
G1 X148.882 Y141.644 E.01228
G1 X142.935 Y135.698 E.25913
G1 X142.935 Y135.163 E.01648
G1 X149.06 Y141.288 E.26689
G1 X149.239 Y140.932 E.01228
G1 X142.935 Y134.628 E.27466
G1 X142.935 Y134.094 E.01648
G1 X149.417 Y140.575 E.28243
G1 X149.595 Y140.219 E.01228
G1 X142.935 Y133.559 E.29019
G1 X142.935 Y133.024 E.01648
G1 X149.773 Y139.862 E.29796
G1 X149.952 Y139.506 E.01228
G1 X142.935 Y132.489 E.30573
G1 X142.935 Y131.955 E.01648
G1 X150.13 Y139.149 E.31349
G1 X150.308 Y138.793 E.01228
G1 X142.935 Y131.42 E.32126
G1 X142.935 Y130.885 E.01648
G1 X150.486 Y138.436 E.32903
G1 X150.664 Y138.08 E.01228
G1 X142.935 Y130.35 E.3368
G1 X142.935 Y129.816 E.01648
G1 X150.843 Y137.723 E.34456
G1 X151.021 Y137.367 E.01228
G1 X142.935 Y129.281 E.35233
G1 X142.935 Y128.746 E.01648
G1 X151.199 Y137.01 E.3601
G1 X151.377 Y136.654 E.01228
G1 X142.935 Y128.211 E.36786
G1 X142.935 Y127.677 E.01648
G1 X151.556 Y136.297 E.37563
G1 X151.734 Y135.941 E.01228
G1 X142.935 Y127.142 E.3834
G1 X142.935 Y126.607 E.01648
G1 X151.912 Y135.584 E.39117
G1 X152.065 Y135.279 E.0105
G1 X152.065 Y135.202 E.00238
G1 X142.935 Y126.072 E.39781
G1 X142.935 Y125.538 E.01648
G1 X152.065 Y134.667 E.39781
G1 X152.065 Y134.132 E.01648
G1 X142.935 Y125.003 E.39781
G1 X142.935 Y124.468 E.01648
G1 X152.065 Y133.598 E.39781
G1 X152.065 Y133.063 E.01648
G1 X142.935 Y123.933 E.39781
G1 X142.935 Y123.399 E.01648
G1 X152.065 Y132.528 E.39781
G1 X152.065 Y131.993 E.01648
G1 X142.935 Y122.864 E.39781
G1 X142.935 Y122.329 E.01648
G1 X152.065 Y131.459 E.39781
G1 X152.065 Y130.924 E.01648
G1 X142.935 Y121.795 E.39781
G1 X142.935 Y121.26 E.01648
G1 X152.065 Y130.389 E.39781
G1 X152.065 Y129.854 E.01648
G1 X142.935 Y120.725 E.39781
G1 X142.935 Y120.19 E.01648
G1 X152.065 Y129.32 E.39781
G1 X152.065 Y128.785 E.01648
G1 X142.935 Y119.656 E.39781
G1 X142.935 Y119.121 E.01648
G1 X152.065 Y128.25 E.39781
G1 X152.065 Y127.715 E.01648
G1 X142.935 Y118.586 E.39781
G1 X142.935 Y118.051 E.01648
G1 X152.065 Y127.181 E.39781
G1 X152.065 Y126.646 E.01648
G1 X142.935 Y117.517 E.39781
G1 X142.935 Y116.982 E.01648
G1 X152.065 Y126.111 E.39781
G1 X152.065 Y125.576 E.01648
G1 X142.935 Y116.447 E.39781
G1 X142.935 Y115.912 E.01648
G1 X152.065 Y125.042 E.39781
G1 X152.065 Y124.507 E.01648
G1 X142.935 Y115.378 E.39781
G1 X142.935 Y114.843 E.01648
G1 X152.065 Y123.972 E.39781
G1 X152.065 Y123.437 E.01648
G1 X142.935 Y114.308 E.39781
G1 X142.935 Y113.773 E.01648
G1 X152.065 Y122.903 E.39781
G1 X152.065 Y122.368 E.01648
G1 X142.935 Y113.239 E.39781
G1 X142.935 Y112.704 E.01648
G1 X152.065 Y121.833 E.39781
G1 X152.065 Y121.298 E.01648
G1 X142.935 Y112.169 E.39781
G1 X142.935 Y111.634 E.01648
G1 X152.065 Y120.764 E.39781
G1 X152.065 Y120.229 E.01648
G1 X142.935 Y111.1 E.39781
G1 X142.935 Y110.565 E.01648
G1 X152.065 Y119.694 E.39781
G1 X152.065 Y119.16 E.01648
G1 X142.935 Y110.03 E.39781
G1 X142.935 Y109.495 E.01648
G1 X152.065 Y118.625 E.39781
G1 X152.065 Y118.09 E.01648
G1 X142.935 Y108.961 E.39781
G1 X142.935 Y108.426 E.01648
G1 X152.065 Y117.555 E.39781
G1 X152.065 Y117.021 E.01648
G1 X142.935 Y107.891 E.39781
G1 X142.935 Y107.356 E.01648
G1 X152.065 Y116.486 E.39781
G1 X152.065 Y115.951 E.01648
G1 X142.935 Y106.822 E.39781
G1 X142.935 Y106.435 E.01191
G1 X143.084 Y106.435 E.00457
G1 X152.065 Y115.416 E.39134
G1 X152.065 Y114.882 E.01648
G1 X143.618 Y106.435 E.36804
G1 X144.153 Y106.435 E.01648
G1 X152.065 Y114.347 E.34474
G1 X152.065 Y113.812 E.01648
G1 X144.688 Y106.435 E.32144
G1 X145.223 Y106.435 E.01648
G1 X152.065 Y113.277 E.29814
G1 X152.065 Y112.743 E.01648
G1 X145.757 Y106.435 E.27484
G1 X146.292 Y106.435 E.01648
G1 X152.065 Y112.208 E.25154
G1 X152.065 Y111.673 E.01648
G1 X146.827 Y106.435 E.22824
G1 X147.362 Y106.435 E.01648
G1 X152.065 Y111.138 E.20493
G1 X152.065 Y110.604 E.01648
G1 X147.896 Y106.435 E.18163
G1 X148.431 Y106.435 E.01648
G1 X152.065 Y110.069 E.15833
G1 X152.065 Y109.534 E.01648
G1 X148.966 Y106.435 E.13503
G1 X149.501 Y106.435 E.01648
G1 X152.065 Y108.999 E.11173
G1 X152.065 Y108.465 E.01648
G1 X150.035 Y106.435 E.08843
G1 X150.57 Y106.435 E.01648
G1 X152.065 Y107.93 E.06513
G1 X152.065 Y107.395 E.01648
G1 X151.105 Y106.435 E.04183
G1 X151.64 Y106.435 E.01648
G1 X152.234 Y107.03 E.02592
; CHANGE_LAYER
; Z_HEIGHT: 0.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X151.64 Y106.435 E-.31965
G1 X151.105 Y106.435 E-.20321
G1 X151.546 Y106.877 E-.23715
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 4/50
; update layer progress
M73 L4
M991 S0 P3 ;notify layer change
M106 S201.45
; OBJECT_ID: 97
M204 S10000
G17
G3 Z1 I-1.163 J-.36 P1  F42000
G1 X142.554 Y135.941 Z1
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13747
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
M73 P47 R9
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z1.2 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z1.2
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z1.2 F4000
            G39.3 S1
            G0 Z1.2 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X136.421 Y138.502 F42000
G1 Z.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13747
M204 S6000
G1 X137.954 Y137.954 E.05401
G1 X145.216 Y145.216 E.34069
G1 X147.345 Y144.684 E.0728
G1 X149.017 Y141.341 E.12398
G1 X142.95 Y135.274 E.2846
G1 X142.95 Y133.646 E.05401
M204 S10000
G1 X151.178 Y106.45 F42000
G1 F13747
M204 S6000
M73 P48 R9
G1 X149.55 Y106.45 E.05401
G1 X142.95 Y113.05 E.30959
G1 X142.95 Y112.246 E.02664
G1 X152.05 Y121.346 E.42687
G1 X152.05 Y119.302 E.06779
G1 X142.95 Y128.402 E.42687
G1 X142.95 Y127.598 E.02664
G1 X151.576 Y136.224 E.40463
G1 X152.05 Y135.276 E.03516
G1 X152.05 Y134.654 E.02062
G1 X140.245 Y146.459 E.5538
G1 X139.076 Y146.752 E.03997
G1 X132.298 Y139.974 E.31795
G1 X130.867 Y140.485 E.05042
G1 X123.065 Y148.287 E.36598
G1 X125.99 Y149.018 E.10001
G1 X113.193 Y136.221 E.60034
G1 X113.05 Y136.17 E.00505
G1 X113.05 Y136.078 E.00306
G1 X103.95 Y126.978 E.42687
G1 X103.95 Y129.022 E.06779
G1 X113.05 Y119.922 E.42687
G1 X113.05 Y120.726 E.02664
G1 X103.95 Y111.626 E.42687
G1 X103.95 Y113.67 E.06779
G1 X111.17 Y106.45 E.33869
G1 X106.45 Y106.45 E.15656
G1 X113.05 Y113.05 E.30959
G1 X113.05 Y112.247 E.02664
G1 X103.95 Y121.346 E.42687
G1 X103.95 Y119.302 E.06779
G1 X113.05 Y128.402 E.42687
G1 X113.05 Y127.598 E.02664
G1 X104.424 Y136.224 E.40463
G1 X103.95 Y135.276 E.03516
G1 X103.95 Y134.654 E.02062
G1 X115.755 Y146.459 E.5538
G1 X116.924 Y146.752 E.03997
G1 X123.702 Y139.974 E.31795
G1 X125.133 Y140.485 E.05042
G1 X132.935 Y148.287 E.36598
G1 X130.01 Y149.018 E.10001
G1 X142.807 Y136.221 E.60034
G1 X142.95 Y136.17 E.00505
G1 X142.95 Y136.078 E.00306
G1 X152.05 Y126.978 E.42687
G1 X152.05 Y129.022 E.06779
G1 X142.95 Y119.922 E.42687
G1 X142.95 Y120.726 E.02664
G1 X152.05 Y111.626 E.42687
G1 X152.05 Y113.67 E.06779
G1 X144.83 Y106.45 E.33869
G1 X143.202 Y106.45 E.05401
; WIPE_START
G1 F15476.087
G1 X144.83 Y106.45 E-.61876
G1 X145.093 Y106.713 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X139.25 Y111.624 Z1.2 F42000
G1 X113.05 Y133.646 Z1.2
G1 Z.8
G1 E.8 F1800
G1 F13747
M204 S6000
G1 X113.05 Y135.274 E.05401
G1 X106.983 Y141.341 E.2846
G1 X108.655 Y144.684 E.12398
G1 X110.784 Y145.216 E.0728
G1 X118.046 Y137.954 E.34069
G1 X119.579 Y138.502 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 1
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X118.046 Y137.954 E-.61876
G1 X117.783 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 5/50
; update layer progress
M73 L5
M991 S0 P4 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z1.2 I.111 J1.212 P1  F42000
G1 X142.554 Y135.941 Z1.2
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13882
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z1.4 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z1.4
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z1.4 F4000
            G39.3 S1
            G0 Z1.4 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.95 Y133.646 F42000
G1 Z1
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13882
M204 S6000
G1 X142.95 Y135.274 E.05401
G1 X149.017 Y141.341 E.2846
G1 X147.345 Y144.684 E.12398
G1 X145.216 Y145.216 E.0728
G1 X137.954 Y137.954 E.34069
G1 X136.421 Y138.502 E.05401
; WIPE_START
G1 F15476.087
G1 X137.954 Y137.954 E-.61876
G1 X138.217 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.585 Y138.334 Z1.4 F42000
G1 X119.579 Y138.502 Z1.4
G1 Z1
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X118.046 Y137.954 E.05401
G1 X110.784 Y145.216 E.34069
G1 X108.655 Y144.684 E.0728
G1 X106.983 Y141.341 E.12398
G1 X113.05 Y135.274 E.2846
G1 X113.05 Y133.646 E.05401
; WIPE_START
G1 F15476.087
G1 X113.05 Y135.274 E-.61876
G1 X112.787 Y135.537 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
M73 P49 R9
G1 X118.303 Y130.262 Z1.4 F42000
G1 X143.202 Y106.45 Z1.4
G1 Z1
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X144.83 Y106.45 E.05401
G1 X152.05 Y113.67 E.33869
G1 X152.05 Y111.626 E.06779
G1 X142.95 Y120.726 E.42687
G1 X142.95 Y119.922 E.02664
G1 X152.05 Y129.022 E.42687
G1 X152.05 Y126.978 E.06779
G1 X142.95 Y136.078 E.42687
G1 X142.95 Y136.17 E.00306
G1 X142.807 Y136.221 E.00505
G1 X130.01 Y149.018 E.60034
G1 X132.935 Y148.287 E.10001
G1 X125.133 Y140.485 E.36598
G1 X123.702 Y139.974 E.05042
G1 X116.924 Y146.752 E.31795
G1 X115.755 Y146.459 E.03997
G1 X103.95 Y134.654 E.5538
G1 X103.95 Y135.276 E.02062
G1 X104.424 Y136.224 E.03516
G1 X113.05 Y127.598 E.40463
G1 X113.05 Y128.402 E.02664
G1 X103.95 Y119.302 E.42687
G1 X103.95 Y121.346 E.06779
G1 X113.05 Y112.247 E.42687
G1 X113.05 Y113.05 E.02664
G1 X106.45 Y106.45 E.30959
G1 X111.17 Y106.45 E.15656
G1 X103.95 Y113.67 E.33869
G1 X103.95 Y111.626 E.06779
G1 X113.05 Y120.726 E.42687
G1 X113.05 Y119.922 E.02664
G1 X103.95 Y129.022 E.42687
G1 X103.95 Y126.978 E.06779
G1 X113.05 Y136.078 E.42687
G1 X113.05 Y136.17 E.00306
G1 X113.193 Y136.221 E.00505
G1 X125.99 Y149.018 E.60034
G1 X123.065 Y148.287 E.10001
G1 X130.867 Y140.485 E.36598
G1 X132.298 Y139.974 E.05042
G1 X139.076 Y146.752 E.31795
G1 X140.245 Y146.459 E.03997
G1 X152.05 Y134.654 E.5538
G1 X152.05 Y135.276 E.02062
G1 X151.576 Y136.224 E.03516
G1 X142.95 Y127.598 E.40463
G1 X142.95 Y128.402 E.02664
G1 X152.05 Y119.302 E.42687
G1 X152.05 Y121.346 E.06779
G1 X142.95 Y112.246 E.42687
G1 X142.95 Y113.05 E.02664
G1 X149.55 Y106.45 E.30959
G1 X151.178 Y106.45 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 1.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X149.55 Y106.45 E-.61876
G1 X149.287 Y106.713 E-.14125
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 6/50
; update layer progress
M73 L6
M991 S0 P5 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z1.4 I-1.186 J-.273 P1  F42000
G1 X142.554 Y135.941 Z1.4
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13743
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z1.6 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z1.6
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z1.6 F4000
            G39.3 S1
            G0 Z1.6 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X136.421 Y138.502 F42000
G1 Z1.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13743
M204 S6000
G1 X137.954 Y137.954 E.05401
G1 X145.216 Y145.216 E.34069
G1 X147.345 Y144.684 E.0728
G1 X149.017 Y141.341 E.12398
G1 X142.95 Y135.274 E.2846
G1 X142.95 Y133.646 E.05401
M204 S10000
G1 X151.178 Y106.45 F42000
G1 F13743
M204 S6000
G1 X149.55 Y106.45 E.05401
G1 X142.95 Y113.05 E.30959
G1 X142.95 Y112.246 E.02664
G1 X152.05 Y121.346 E.42687
G1 X152.05 Y119.302 E.06779
G1 X142.95 Y128.402 E.42687
G1 X142.95 Y127.598 E.02664
G1 X151.576 Y136.224 E.40463
G1 X152.05 Y135.276 E.03516
G1 X152.05 Y134.654 E.02062
G1 X140.245 Y146.459 E.5538
G1 X139.076 Y146.752 E.03997
G1 X132.298 Y139.974 E.31795
G1 X130.867 Y140.485 E.05042
G1 X123.065 Y148.287 E.36598
G1 X125.99 Y149.018 E.10001
G1 X113.193 Y136.221 E.60034
G1 X113.05 Y136.17 E.00505
G1 X113.05 Y136.078 E.00306
G1 X103.95 Y126.978 E.42687
G1 X103.95 Y129.022 E.06779
G1 X113.05 Y119.922 E.42687
G1 X113.05 Y120.726 E.02664
G1 X103.95 Y111.626 E.42687
G1 X103.95 Y113.67 E.06779
G1 X111.17 Y106.45 E.33869
G1 X106.45 Y106.45 E.15656
M73 P50 R9
G1 X113.05 Y113.05 E.30959
G1 X113.05 Y112.247 E.02664
G1 X103.95 Y121.346 E.42687
G1 X103.95 Y119.302 E.06779
G1 X113.05 Y128.402 E.42687
G1 X113.05 Y127.598 E.02664
G1 X104.424 Y136.224 E.40463
G1 X103.95 Y135.276 E.03516
G1 X103.95 Y134.654 E.02062
G1 X115.755 Y146.459 E.5538
G1 X116.924 Y146.752 E.03997
G1 X123.702 Y139.974 E.31795
G1 X125.133 Y140.485 E.05042
G1 X132.935 Y148.287 E.36598
G1 X130.01 Y149.018 E.10001
G1 X142.807 Y136.221 E.60034
G1 X142.95 Y136.17 E.00505
G1 X142.95 Y136.078 E.00306
G1 X152.05 Y126.978 E.42687
G1 X152.05 Y129.022 E.06779
G1 X142.95 Y119.922 E.42687
G1 X142.95 Y120.726 E.02664
G1 X152.05 Y111.626 E.42687
G1 X152.05 Y113.67 E.06779
G1 X144.83 Y106.45 E.33869
G1 X143.202 Y106.45 E.05401
; WIPE_START
G1 F15476.087
G1 X144.83 Y106.45 E-.61876
G1 X145.093 Y106.713 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X139.25 Y111.624 Z1.6 F42000
G1 X113.05 Y133.646 Z1.6
G1 Z1.2
G1 E.8 F1800
G1 F13743
M204 S6000
G1 X113.05 Y135.274 E.05401
G1 X106.983 Y141.341 E.2846
G1 X108.655 Y144.684 E.12398
G1 X110.784 Y145.216 E.0728
G1 X118.046 Y137.954 E.34069
G1 X119.579 Y138.502 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 1.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X118.046 Y137.954 E-.61876
G1 X117.783 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 7/50
; update layer progress
M73 L7
M991 S0 P6 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z1.6 I.111 J1.212 P1  F42000
G1 X142.554 Y135.941 Z1.6
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13882
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z1.8 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z1.8
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z1.8 F4000
            G39.3 S1
            G0 Z1.8 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.95 Y133.646 F42000
G1 Z1.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13882
M204 S6000
G1 X142.95 Y135.274 E.05401
G1 X149.017 Y141.341 E.2846
G1 X147.345 Y144.684 E.12398
G1 X145.216 Y145.216 E.0728
G1 X137.954 Y137.954 E.34069
G1 X136.421 Y138.502 E.05401
; WIPE_START
G1 F15476.087
G1 X137.954 Y137.954 E-.61876
G1 X138.217 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.585 Y138.334 Z1.8 F42000
G1 X119.579 Y138.502 Z1.8
G1 Z1.4
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X118.046 Y137.954 E.05401
G1 X110.784 Y145.216 E.34069
G1 X108.655 Y144.684 E.0728
G1 X106.983 Y141.341 E.12398
G1 X113.05 Y135.274 E.2846
G1 X113.05 Y133.646 E.05401
; WIPE_START
G1 F15476.087
G1 X113.05 Y135.274 E-.61876
G1 X112.787 Y135.537 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.303 Y130.262 Z1.8 F42000
G1 X143.202 Y106.45 Z1.8
G1 Z1.4
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X144.83 Y106.45 E.05401
G1 X152.05 Y113.67 E.33869
G1 X152.05 Y111.626 E.06779
G1 X142.95 Y120.726 E.42687
G1 X142.95 Y119.922 E.02664
G1 X152.05 Y129.022 E.42687
G1 X152.05 Y126.978 E.06779
G1 X142.95 Y136.078 E.42687
G1 X142.95 Y136.17 E.00306
G1 X142.807 Y136.221 E.00505
G1 X130.01 Y149.018 E.60034
G1 X132.935 Y148.287 E.10001
G1 X125.133 Y140.485 E.36598
G1 X123.702 Y139.974 E.05042
G1 X116.924 Y146.752 E.31795
G1 X115.755 Y146.459 E.03997
G1 X103.95 Y134.654 E.5538
G1 X103.95 Y135.276 E.02062
G1 X104.424 Y136.224 E.03516
G1 X113.05 Y127.598 E.40463
G1 X113.05 Y128.402 E.02664
G1 X103.95 Y119.302 E.42687
G1 X103.95 Y121.346 E.06779
G1 X113.05 Y112.247 E.42687
G1 X113.05 Y113.05 E.02664
G1 X106.45 Y106.45 E.30959
G1 X111.17 Y106.45 E.15656
G1 X103.95 Y113.67 E.33869
G1 X103.95 Y111.626 E.06779
G1 X113.05 Y120.726 E.42687
G1 X113.05 Y119.922 E.02664
G1 X103.95 Y129.022 E.42687
G1 X103.95 Y126.978 E.06779
G1 X113.05 Y136.078 E.42687
G1 X113.05 Y136.17 E.00306
G1 X113.193 Y136.221 E.00505
G1 X125.99 Y149.018 E.60034
G1 X123.065 Y148.287 E.10001
G1 X130.867 Y140.485 E.36598
G1 X132.298 Y139.974 E.05042
G1 X139.076 Y146.752 E.31795
G1 X140.245 Y146.459 E.03997
G1 X152.05 Y134.654 E.5538
G1 X152.05 Y135.276 E.02062
G1 X151.576 Y136.224 E.03516
G1 X142.95 Y127.598 E.40463
G1 X142.95 Y128.402 E.02664
G1 X152.05 Y119.302 E.42687
G1 X152.05 Y121.346 E.06779
G1 X142.95 Y112.246 E.42687
G1 X142.95 Y113.05 E.02664
G1 X149.55 Y106.45 E.30959
G1 X151.178 Y106.45 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 1.6
; LAYER_HEIGHT: 0.2
; WIPE_START
M73 P51 R9
G1 F15476.087
G1 X149.55 Y106.45 E-.61876
G1 X149.287 Y106.713 E-.14125
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 8/50
; update layer progress
M73 L8
M991 S0 P7 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z1.8 I-1.186 J-.273 P1  F42000
G1 X142.554 Y135.941 Z1.8
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13743
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z2 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z2
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z2 F4000
            G39.3 S1
            G0 Z2 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X136.421 Y138.502 F42000
G1 Z1.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13743
M204 S6000
G1 X137.954 Y137.954 E.05401
G1 X145.216 Y145.216 E.34069
G1 X147.345 Y144.684 E.0728
G1 X149.017 Y141.341 E.12398
G1 X142.95 Y135.274 E.2846
G1 X142.95 Y133.646 E.05401
M204 S10000
G1 X151.178 Y106.45 F42000
G1 F13743
M204 S6000
G1 X149.55 Y106.45 E.05401
G1 X142.95 Y113.05 E.30959
G1 X142.95 Y112.246 E.02664
G1 X152.05 Y121.346 E.42687
G1 X152.05 Y119.302 E.06779
G1 X142.95 Y128.402 E.42687
G1 X142.95 Y127.598 E.02664
G1 X151.576 Y136.224 E.40463
G1 X152.05 Y135.276 E.03516
G1 X152.05 Y134.654 E.02062
G1 X140.245 Y146.459 E.5538
G1 X139.076 Y146.752 E.03997
G1 X132.298 Y139.974 E.31795
G1 X130.867 Y140.485 E.05042
G1 X123.065 Y148.287 E.36598
G1 X125.99 Y149.018 E.10001
G1 X113.193 Y136.221 E.60034
G1 X113.05 Y136.17 E.00505
G1 X113.05 Y136.078 E.00306
G1 X103.95 Y126.978 E.42687
G1 X103.95 Y129.022 E.06779
G1 X113.05 Y119.922 E.42687
G1 X113.05 Y120.726 E.02664
G1 X103.95 Y111.626 E.42687
G1 X103.95 Y113.67 E.06779
G1 X111.17 Y106.45 E.33869
G1 X106.45 Y106.45 E.15656
G1 X113.05 Y113.05 E.30959
G1 X113.05 Y112.247 E.02664
G1 X103.95 Y121.346 E.42687
G1 X103.95 Y119.302 E.06779
G1 X113.05 Y128.402 E.42687
G1 X113.05 Y127.598 E.02664
G1 X104.424 Y136.224 E.40463
G1 X103.95 Y135.276 E.03516
G1 X103.95 Y134.654 E.02062
G1 X115.755 Y146.459 E.5538
G1 X116.924 Y146.752 E.03997
G1 X123.702 Y139.974 E.31795
G1 X125.133 Y140.485 E.05042
G1 X132.935 Y148.287 E.36598
G1 X130.01 Y149.018 E.10001
G1 X142.807 Y136.221 E.60034
G1 X142.95 Y136.17 E.00505
G1 X142.95 Y136.078 E.00306
G1 X152.05 Y126.978 E.42687
G1 X152.05 Y129.022 E.06779
G1 X142.95 Y119.922 E.42687
G1 X142.95 Y120.726 E.02664
G1 X152.05 Y111.626 E.42687
G1 X152.05 Y113.67 E.06779
G1 X144.83 Y106.45 E.33869
G1 X143.202 Y106.45 E.05401
; WIPE_START
G1 F15476.087
G1 X144.83 Y106.45 E-.61876
G1 X145.093 Y106.713 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X139.25 Y111.624 Z2 F42000
G1 X113.05 Y133.646 Z2
G1 Z1.6
G1 E.8 F1800
G1 F13743
M204 S6000
G1 X113.05 Y135.274 E.05401
G1 X106.983 Y141.341 E.2846
G1 X108.655 Y144.684 E.12398
G1 X110.784 Y145.216 E.0728
G1 X118.046 Y137.954 E.34069
G1 X119.579 Y138.502 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 1.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X118.046 Y137.954 E-.61876
G1 X117.783 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 9/50
; update layer progress
M73 L9
M991 S0 P8 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z2 I.111 J1.212 P1  F42000
G1 X142.554 Y135.941 Z2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13882
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
M73 P52 R9
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z2.2 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z2.2
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z2.2 F4000
            G39.3 S1
            G0 Z2.2 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.95 Y133.646 F42000
G1 Z1.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13882
M204 S6000
G1 X142.95 Y135.274 E.05401
G1 X149.017 Y141.341 E.2846
G1 X147.345 Y144.684 E.12398
G1 X145.216 Y145.216 E.0728
G1 X137.954 Y137.954 E.34069
G1 X136.421 Y138.502 E.05401
; WIPE_START
G1 F15476.087
G1 X137.954 Y137.954 E-.61876
G1 X138.217 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.585 Y138.334 Z2.2 F42000
G1 X119.579 Y138.502 Z2.2
G1 Z1.8
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X118.046 Y137.954 E.05401
G1 X110.784 Y145.216 E.34069
G1 X108.655 Y144.684 E.0728
G1 X106.983 Y141.341 E.12398
G1 X113.05 Y135.274 E.2846
G1 X113.05 Y133.646 E.05401
; WIPE_START
G1 F15476.087
G1 X113.05 Y135.274 E-.61876
G1 X112.787 Y135.537 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.303 Y130.262 Z2.2 F42000
G1 X143.202 Y106.45 Z2.2
G1 Z1.8
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X144.83 Y106.45 E.05401
G1 X152.05 Y113.67 E.33869
G1 X152.05 Y111.626 E.06779
G1 X142.95 Y120.726 E.42687
G1 X142.95 Y119.922 E.02664
G1 X152.05 Y129.022 E.42687
G1 X152.05 Y126.978 E.06779
G1 X142.95 Y136.078 E.42687
G1 X142.95 Y136.17 E.00306
G1 X142.807 Y136.221 E.00505
G1 X130.01 Y149.018 E.60034
G1 X132.935 Y148.287 E.10001
G1 X125.133 Y140.485 E.36598
G1 X123.702 Y139.974 E.05042
G1 X116.924 Y146.752 E.31795
G1 X115.755 Y146.459 E.03997
G1 X103.95 Y134.654 E.5538
G1 X103.95 Y135.276 E.02062
G1 X104.424 Y136.224 E.03516
G1 X113.05 Y127.598 E.40463
G1 X113.05 Y128.402 E.02664
G1 X103.95 Y119.302 E.42687
G1 X103.95 Y121.346 E.06779
G1 X113.05 Y112.247 E.42687
G1 X113.05 Y113.05 E.02664
G1 X106.45 Y106.45 E.30959
G1 X111.17 Y106.45 E.15656
G1 X103.95 Y113.67 E.33869
G1 X103.95 Y111.626 E.06779
G1 X113.05 Y120.726 E.42687
G1 X113.05 Y119.922 E.02664
G1 X103.95 Y129.022 E.42687
G1 X103.95 Y126.978 E.06779
G1 X113.05 Y136.078 E.42687
G1 X113.05 Y136.17 E.00306
G1 X113.193 Y136.221 E.00505
G1 X125.99 Y149.018 E.60034
G1 X123.065 Y148.287 E.10001
G1 X130.867 Y140.485 E.36598
G1 X132.298 Y139.974 E.05042
G1 X139.076 Y146.752 E.31795
G1 X140.245 Y146.459 E.03997
G1 X152.05 Y134.654 E.5538
G1 X152.05 Y135.276 E.02062
G1 X151.576 Y136.224 E.03516
G1 X142.95 Y127.598 E.40463
G1 X142.95 Y128.402 E.02664
G1 X152.05 Y119.302 E.42687
G1 X152.05 Y121.346 E.06779
G1 X142.95 Y112.246 E.42687
G1 X142.95 Y113.05 E.02664
G1 X149.55 Y106.45 E.30959
G1 X151.178 Y106.45 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X149.55 Y106.45 E-.61876
G1 X149.287 Y106.713 E-.14125
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 10/50
; update layer progress
M73 L10
M991 S0 P9 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z2.2 I-1.186 J-.273 P1  F42000
G1 X142.554 Y135.941 Z2.2
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13743
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z2.4 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z2.4
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z2.4 F4000
            G39.3 S1
            G0 Z2.4 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X136.421 Y138.502 F42000
G1 Z2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13743
M204 S6000
G1 X137.954 Y137.954 E.05401
G1 X145.216 Y145.216 E.34069
G1 X147.345 Y144.684 E.0728
G1 X149.017 Y141.341 E.12398
G1 X142.95 Y135.274 E.2846
G1 X142.95 Y133.646 E.05401
M204 S10000
G1 X151.178 Y106.45 F42000
G1 F13743
M204 S6000
G1 X149.55 Y106.45 E.05401
G1 X142.95 Y113.05 E.30959
G1 X142.95 Y112.246 E.02664
G1 X152.05 Y121.346 E.42687
G1 X152.05 Y119.302 E.06779
G1 X142.95 Y128.402 E.42687
G1 X142.95 Y127.598 E.02664
M73 P53 R9
G1 X151.576 Y136.224 E.40463
G1 X152.05 Y135.276 E.03516
G1 X152.05 Y134.654 E.02062
G1 X140.245 Y146.459 E.5538
G1 X139.076 Y146.752 E.03997
G1 X132.298 Y139.974 E.31795
M73 P53 R8
G1 X130.867 Y140.485 E.05042
G1 X123.065 Y148.287 E.36598
G1 X125.99 Y149.018 E.10001
G1 X113.193 Y136.221 E.60034
G1 X113.05 Y136.17 E.00505
G1 X113.05 Y136.078 E.00306
G1 X103.95 Y126.978 E.42687
G1 X103.95 Y129.022 E.06779
G1 X113.05 Y119.922 E.42687
G1 X113.05 Y120.726 E.02664
G1 X103.95 Y111.626 E.42687
G1 X103.95 Y113.67 E.06779
G1 X111.17 Y106.45 E.33869
G1 X106.45 Y106.45 E.15656
G1 X113.05 Y113.05 E.30959
G1 X113.05 Y112.247 E.02664
G1 X103.95 Y121.346 E.42687
G1 X103.95 Y119.302 E.06779
G1 X113.05 Y128.402 E.42687
G1 X113.05 Y127.598 E.02664
G1 X104.424 Y136.224 E.40463
G1 X103.95 Y135.276 E.03516
G1 X103.95 Y134.654 E.02062
G1 X115.755 Y146.459 E.5538
G1 X116.924 Y146.752 E.03997
G1 X123.702 Y139.974 E.31795
G1 X125.133 Y140.485 E.05042
G1 X132.935 Y148.287 E.36598
G1 X130.01 Y149.018 E.10001
G1 X142.807 Y136.221 E.60034
G1 X142.95 Y136.17 E.00505
G1 X142.95 Y136.078 E.00306
G1 X152.05 Y126.978 E.42687
G1 X152.05 Y129.022 E.06779
G1 X142.95 Y119.922 E.42687
G1 X142.95 Y120.726 E.02664
G1 X152.05 Y111.626 E.42687
G1 X152.05 Y113.67 E.06779
G1 X144.83 Y106.45 E.33869
G1 X143.202 Y106.45 E.05401
; WIPE_START
G1 F15476.087
G1 X144.83 Y106.45 E-.61876
G1 X145.093 Y106.713 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X139.25 Y111.624 Z2.4 F42000
G1 X113.05 Y133.646 Z2.4
G1 Z2
G1 E.8 F1800
G1 F13743
M204 S6000
G1 X113.05 Y135.274 E.05401
G1 X106.983 Y141.341 E.2846
G1 X108.655 Y144.684 E.12398
G1 X110.784 Y145.216 E.0728
G1 X118.046 Y137.954 E.34069
G1 X119.579 Y138.502 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 2.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X118.046 Y137.954 E-.61876
G1 X117.783 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 11/50
; update layer progress
M73 L11
M991 S0 P10 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z2.4 I.111 J1.212 P1  F42000
G1 X142.554 Y135.941 Z2.4
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13882
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z2.6 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z2.6
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z2.6 F4000
            G39.3 S1
            G0 Z2.6 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.95 Y133.646 F42000
G1 Z2.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13882
M204 S6000
G1 X142.95 Y135.274 E.05401
G1 X149.017 Y141.341 E.2846
G1 X147.345 Y144.684 E.12398
G1 X145.216 Y145.216 E.0728
G1 X137.954 Y137.954 E.34069
G1 X136.421 Y138.502 E.05401
; WIPE_START
G1 F15476.087
G1 X137.954 Y137.954 E-.61876
G1 X138.217 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.585 Y138.334 Z2.6 F42000
G1 X119.579 Y138.502 Z2.6
G1 Z2.2
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X118.046 Y137.954 E.05401
G1 X110.784 Y145.216 E.34069
G1 X108.655 Y144.684 E.0728
G1 X106.983 Y141.341 E.12398
G1 X113.05 Y135.274 E.2846
G1 X113.05 Y133.646 E.05401
; WIPE_START
G1 F15476.087
G1 X113.05 Y135.274 E-.61876
G1 X112.787 Y135.537 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.303 Y130.262 Z2.6 F42000
G1 X143.202 Y106.45 Z2.6
G1 Z2.2
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X144.83 Y106.45 E.05401
G1 X152.05 Y113.67 E.33869
G1 X152.05 Y111.626 E.06779
G1 X142.95 Y120.726 E.42687
G1 X142.95 Y119.922 E.02664
G1 X152.05 Y129.022 E.42687
M73 P54 R8
G1 X152.05 Y126.978 E.06779
G1 X142.95 Y136.078 E.42687
G1 X142.95 Y136.17 E.00306
G1 X142.807 Y136.221 E.00505
G1 X130.01 Y149.018 E.60034
G1 X132.935 Y148.287 E.10001
G1 X125.133 Y140.485 E.36598
G1 X123.702 Y139.974 E.05042
G1 X116.924 Y146.752 E.31795
G1 X115.755 Y146.459 E.03997
G1 X103.95 Y134.654 E.5538
G1 X103.95 Y135.276 E.02062
G1 X104.424 Y136.224 E.03516
G1 X113.05 Y127.598 E.40463
G1 X113.05 Y128.402 E.02664
G1 X103.95 Y119.302 E.42687
G1 X103.95 Y121.346 E.06779
G1 X113.05 Y112.247 E.42687
G1 X113.05 Y113.05 E.02664
G1 X106.45 Y106.45 E.30959
G1 X111.17 Y106.45 E.15656
G1 X103.95 Y113.67 E.33869
G1 X103.95 Y111.626 E.06779
G1 X113.05 Y120.726 E.42687
G1 X113.05 Y119.922 E.02664
G1 X103.95 Y129.022 E.42687
G1 X103.95 Y126.978 E.06779
G1 X113.05 Y136.078 E.42687
G1 X113.05 Y136.17 E.00306
G1 X113.193 Y136.221 E.00505
G1 X125.99 Y149.018 E.60034
G1 X123.065 Y148.287 E.10001
G1 X130.867 Y140.485 E.36598
G1 X132.298 Y139.974 E.05042
G1 X139.076 Y146.752 E.31795
G1 X140.245 Y146.459 E.03997
G1 X152.05 Y134.654 E.5538
G1 X152.05 Y135.276 E.02062
G1 X151.576 Y136.224 E.03516
G1 X142.95 Y127.598 E.40463
G1 X142.95 Y128.402 E.02664
G1 X152.05 Y119.302 E.42687
G1 X152.05 Y121.346 E.06779
G1 X142.95 Y112.246 E.42687
G1 X142.95 Y113.05 E.02664
G1 X149.55 Y106.45 E.30959
G1 X151.178 Y106.45 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 2.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X149.55 Y106.45 E-.61876
G1 X149.287 Y106.713 E-.14125
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 12/50
; update layer progress
M73 L12
M991 S0 P11 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z2.6 I-1.186 J-.273 P1  F42000
G1 X142.554 Y135.941 Z2.6
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13743
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z2.8 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z2.8
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z2.8 F4000
            G39.3 S1
            G0 Z2.8 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X136.421 Y138.502 F42000
G1 Z2.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13743
M204 S6000
G1 X137.954 Y137.954 E.05401
G1 X145.216 Y145.216 E.34069
G1 X147.345 Y144.684 E.0728
G1 X149.017 Y141.341 E.12398
G1 X142.95 Y135.274 E.2846
G1 X142.95 Y133.646 E.05401
M204 S10000
G1 X151.178 Y106.45 F42000
G1 F13743
M204 S6000
G1 X149.55 Y106.45 E.05401
G1 X142.95 Y113.05 E.30959
G1 X142.95 Y112.246 E.02664
G1 X152.05 Y121.346 E.42687
G1 X152.05 Y119.302 E.06779
G1 X142.95 Y128.402 E.42687
G1 X142.95 Y127.598 E.02664
G1 X151.576 Y136.224 E.40463
G1 X152.05 Y135.276 E.03516
G1 X152.05 Y134.654 E.02062
G1 X140.245 Y146.459 E.5538
G1 X139.076 Y146.752 E.03997
G1 X132.298 Y139.974 E.31795
G1 X130.867 Y140.485 E.05042
G1 X123.065 Y148.287 E.36598
G1 X125.99 Y149.018 E.10001
G1 X113.193 Y136.221 E.60034
G1 X113.05 Y136.17 E.00505
G1 X113.05 Y136.078 E.00306
G1 X103.95 Y126.978 E.42687
G1 X103.95 Y129.022 E.06779
G1 X113.05 Y119.922 E.42687
G1 X113.05 Y120.726 E.02664
G1 X103.95 Y111.626 E.42687
G1 X103.95 Y113.67 E.06779
G1 X111.17 Y106.45 E.33869
G1 X106.45 Y106.45 E.15656
G1 X113.05 Y113.05 E.30959
G1 X113.05 Y112.247 E.02664
G1 X103.95 Y121.346 E.42687
G1 X103.95 Y119.302 E.06779
G1 X113.05 Y128.402 E.42687
M73 P55 R8
G1 X113.05 Y127.598 E.02664
G1 X104.424 Y136.224 E.40463
G1 X103.95 Y135.276 E.03516
G1 X103.95 Y134.654 E.02062
G1 X115.755 Y146.459 E.5538
G1 X116.924 Y146.752 E.03997
G1 X123.702 Y139.974 E.31795
G1 X125.133 Y140.485 E.05042
G1 X132.935 Y148.287 E.36598
G1 X130.01 Y149.018 E.10001
G1 X142.807 Y136.221 E.60034
G1 X142.95 Y136.17 E.00505
G1 X142.95 Y136.078 E.00306
G1 X152.05 Y126.978 E.42687
G1 X152.05 Y129.022 E.06779
G1 X142.95 Y119.922 E.42687
G1 X142.95 Y120.726 E.02664
G1 X152.05 Y111.626 E.42687
G1 X152.05 Y113.67 E.06779
G1 X144.83 Y106.45 E.33869
G1 X143.202 Y106.45 E.05401
; WIPE_START
G1 F15476.087
G1 X144.83 Y106.45 E-.61876
G1 X145.093 Y106.713 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X139.25 Y111.624 Z2.8 F42000
G1 X113.05 Y133.646 Z2.8
G1 Z2.4
G1 E.8 F1800
G1 F13743
M204 S6000
G1 X113.05 Y135.274 E.05401
G1 X106.983 Y141.341 E.2846
G1 X108.655 Y144.684 E.12398
G1 X110.784 Y145.216 E.0728
G1 X118.046 Y137.954 E.34069
G1 X119.579 Y138.502 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 2.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X118.046 Y137.954 E-.61876
G1 X117.783 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 13/50
; update layer progress
M73 L13
M991 S0 P12 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z2.8 I.111 J1.212 P1  F42000
G1 X142.554 Y135.941 Z2.8
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13882
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z3 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z3
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z3 F4000
            G39.3 S1
            G0 Z3 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.95 Y133.646 F42000
G1 Z2.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13882
M204 S6000
G1 X142.95 Y135.274 E.05401
G1 X149.017 Y141.341 E.2846
G1 X147.345 Y144.684 E.12398
G1 X145.216 Y145.216 E.0728
G1 X137.954 Y137.954 E.34069
G1 X136.421 Y138.502 E.05401
; WIPE_START
G1 F15476.087
G1 X137.954 Y137.954 E-.61876
G1 X138.217 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.585 Y138.334 Z3 F42000
G1 X119.579 Y138.502 Z3
G1 Z2.6
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X118.046 Y137.954 E.05401
G1 X110.784 Y145.216 E.34069
G1 X108.655 Y144.684 E.0728
G1 X106.983 Y141.341 E.12398
G1 X113.05 Y135.274 E.2846
G1 X113.05 Y133.646 E.05401
; WIPE_START
G1 F15476.087
G1 X113.05 Y135.274 E-.61876
G1 X112.787 Y135.537 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.303 Y130.262 Z3 F42000
G1 X143.202 Y106.45 Z3
G1 Z2.6
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X144.83 Y106.45 E.05401
G1 X152.05 Y113.67 E.33869
G1 X152.05 Y111.626 E.06779
G1 X142.95 Y120.726 E.42687
G1 X142.95 Y119.922 E.02664
G1 X152.05 Y129.022 E.42687
G1 X152.05 Y126.978 E.06779
G1 X142.95 Y136.078 E.42687
G1 X142.95 Y136.17 E.00306
G1 X142.807 Y136.221 E.00505
G1 X130.01 Y149.018 E.60034
G1 X132.935 Y148.287 E.10001
G1 X125.133 Y140.485 E.36598
G1 X123.702 Y139.974 E.05042
G1 X116.924 Y146.752 E.31795
G1 X115.755 Y146.459 E.03997
G1 X103.95 Y134.654 E.5538
G1 X103.95 Y135.276 E.02062
G1 X104.424 Y136.224 E.03516
G1 X113.05 Y127.598 E.40463
G1 X113.05 Y128.402 E.02664
G1 X103.95 Y119.302 E.42687
G1 X103.95 Y121.346 E.06779
G1 X113.05 Y112.247 E.42687
G1 X113.05 Y113.05 E.02664
G1 X106.45 Y106.45 E.30959
G1 X111.17 Y106.45 E.15656
G1 X103.95 Y113.67 E.33869
G1 X103.95 Y111.626 E.06779
G1 X113.05 Y120.726 E.42687
G1 X113.05 Y119.922 E.02664
G1 X103.95 Y129.022 E.42687
G1 X103.95 Y126.978 E.06779
G1 X113.05 Y136.078 E.42687
G1 X113.05 Y136.17 E.00306
G1 X113.193 Y136.221 E.00505
G1 X125.99 Y149.018 E.60034
G1 X123.065 Y148.287 E.10001
G1 X130.867 Y140.485 E.36598
G1 X132.298 Y139.974 E.05042
G1 X139.076 Y146.752 E.31795
G1 X140.245 Y146.459 E.03997
G1 X152.05 Y134.654 E.5538
G1 X152.05 Y135.276 E.02062
G1 X151.576 Y136.224 E.03516
G1 X142.95 Y127.598 E.40463
G1 X142.95 Y128.402 E.02664
G1 X152.05 Y119.302 E.42687
G1 X152.05 Y121.346 E.06779
G1 X142.95 Y112.246 E.42687
G1 X142.95 Y113.05 E.02664
G1 X149.55 Y106.45 E.30959
G1 X151.178 Y106.45 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 2.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X149.55 Y106.45 E-.61876
G1 X149.287 Y106.713 E-.14125
; WIPE_END
M73 P56 R8
G1 E-.04 F1800
; layer num/total_layer_count: 14/50
; update layer progress
M73 L14
M991 S0 P13 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z3 I-1.186 J-.273 P1  F42000
G1 X142.554 Y135.941 Z3
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13743
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z3.2 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z3.2
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z3.2 F4000
            G39.3 S1
            G0 Z3.2 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X136.421 Y138.502 F42000
G1 Z2.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13743
M204 S6000
G1 X137.954 Y137.954 E.05401
G1 X145.216 Y145.216 E.34069
G1 X147.345 Y144.684 E.0728
G1 X149.017 Y141.341 E.12398
G1 X142.95 Y135.274 E.2846
G1 X142.95 Y133.646 E.05401
M204 S10000
G1 X151.178 Y106.45 F42000
G1 F13743
M204 S6000
G1 X149.55 Y106.45 E.05401
G1 X142.95 Y113.05 E.30959
G1 X142.95 Y112.246 E.02664
G1 X152.05 Y121.346 E.42687
G1 X152.05 Y119.302 E.06779
G1 X142.95 Y128.402 E.42687
G1 X142.95 Y127.598 E.02664
G1 X151.576 Y136.224 E.40463
G1 X152.05 Y135.276 E.03516
G1 X152.05 Y134.654 E.02062
G1 X140.245 Y146.459 E.5538
G1 X139.076 Y146.752 E.03997
G1 X132.298 Y139.974 E.31795
G1 X130.867 Y140.485 E.05042
G1 X123.065 Y148.287 E.36598
G1 X125.99 Y149.018 E.10001
G1 X113.193 Y136.221 E.60034
G1 X113.05 Y136.17 E.00505
G1 X113.05 Y136.078 E.00306
G1 X103.95 Y126.978 E.42687
G1 X103.95 Y129.022 E.06779
G1 X113.05 Y119.922 E.42687
G1 X113.05 Y120.726 E.02664
G1 X103.95 Y111.626 E.42687
G1 X103.95 Y113.67 E.06779
G1 X111.17 Y106.45 E.33869
G1 X106.45 Y106.45 E.15656
G1 X113.05 Y113.05 E.30959
G1 X113.05 Y112.247 E.02664
G1 X103.95 Y121.346 E.42687
G1 X103.95 Y119.302 E.06779
G1 X113.05 Y128.402 E.42687
G1 X113.05 Y127.598 E.02664
G1 X104.424 Y136.224 E.40463
G1 X103.95 Y135.276 E.03516
G1 X103.95 Y134.654 E.02062
G1 X115.755 Y146.459 E.5538
G1 X116.924 Y146.752 E.03997
G1 X123.702 Y139.974 E.31795
G1 X125.133 Y140.485 E.05042
G1 X132.935 Y148.287 E.36598
G1 X130.01 Y149.018 E.10001
G1 X142.807 Y136.221 E.60034
G1 X142.95 Y136.17 E.00505
G1 X142.95 Y136.078 E.00306
G1 X152.05 Y126.978 E.42687
G1 X152.05 Y129.022 E.06779
G1 X142.95 Y119.922 E.42687
G1 X142.95 Y120.726 E.02664
G1 X152.05 Y111.626 E.42687
G1 X152.05 Y113.67 E.06779
G1 X144.83 Y106.45 E.33869
G1 X143.202 Y106.45 E.05401
; WIPE_START
G1 F15476.087
G1 X144.83 Y106.45 E-.61876
G1 X145.093 Y106.713 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X139.25 Y111.624 Z3.2 F42000
G1 X113.05 Y133.646 Z3.2
G1 Z2.8
G1 E.8 F1800
G1 F13743
M204 S6000
G1 X113.05 Y135.274 E.05401
G1 X106.983 Y141.341 E.2846
G1 X108.655 Y144.684 E.12398
G1 X110.784 Y145.216 E.0728
G1 X118.046 Y137.954 E.34069
G1 X119.579 Y138.502 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 3
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X118.046 Y137.954 E-.61876
G1 X117.783 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 15/50
; update layer progress
M73 L15
M991 S0 P14 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z3.2 I.111 J1.212 P1  F42000
G1 X142.554 Y135.941 Z3.2
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13882
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
M73 P57 R8
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z3.4 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z3.4
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z3.4 F4000
            G39.3 S1
            G0 Z3.4 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.95 Y133.646 F42000
G1 Z3
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13882
M204 S6000
G1 X142.95 Y135.274 E.05401
G1 X149.017 Y141.341 E.2846
G1 X147.345 Y144.684 E.12398
G1 X145.216 Y145.216 E.0728
G1 X137.954 Y137.954 E.34069
G1 X136.421 Y138.502 E.05401
; WIPE_START
G1 F15476.087
G1 X137.954 Y137.954 E-.61876
G1 X138.217 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.585 Y138.334 Z3.4 F42000
G1 X119.579 Y138.502 Z3.4
G1 Z3
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X118.046 Y137.954 E.05401
G1 X110.784 Y145.216 E.34069
G1 X108.655 Y144.684 E.0728
G1 X106.983 Y141.341 E.12398
G1 X113.05 Y135.274 E.2846
G1 X113.05 Y133.646 E.05401
; WIPE_START
G1 F15476.087
G1 X113.05 Y135.274 E-.61876
G1 X112.787 Y135.537 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.303 Y130.262 Z3.4 F42000
G1 X143.202 Y106.45 Z3.4
G1 Z3
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X144.83 Y106.45 E.05401
G1 X152.05 Y113.67 E.33869
G1 X152.05 Y111.626 E.06779
G1 X142.95 Y120.726 E.42687
G1 X142.95 Y119.922 E.02664
G1 X152.05 Y129.022 E.42687
G1 X152.05 Y126.978 E.06779
G1 X142.95 Y136.078 E.42687
G1 X142.95 Y136.17 E.00306
G1 X142.807 Y136.221 E.00505
G1 X130.01 Y149.018 E.60034
G1 X132.935 Y148.287 E.10001
G1 X125.133 Y140.485 E.36598
G1 X123.702 Y139.974 E.05042
G1 X116.924 Y146.752 E.31795
G1 X115.755 Y146.459 E.03997
G1 X103.95 Y134.654 E.5538
G1 X103.95 Y135.276 E.02062
G1 X104.424 Y136.224 E.03516
G1 X113.05 Y127.598 E.40463
G1 X113.05 Y128.402 E.02664
G1 X103.95 Y119.302 E.42687
G1 X103.95 Y121.346 E.06779
G1 X113.05 Y112.247 E.42687
G1 X113.05 Y113.05 E.02664
G1 X106.45 Y106.45 E.30959
G1 X111.17 Y106.45 E.15656
G1 X103.95 Y113.67 E.33869
G1 X103.95 Y111.626 E.06779
G1 X113.05 Y120.726 E.42687
G1 X113.05 Y119.922 E.02664
G1 X103.95 Y129.022 E.42687
G1 X103.95 Y126.978 E.06779
G1 X113.05 Y136.078 E.42687
G1 X113.05 Y136.17 E.00306
G1 X113.193 Y136.221 E.00505
G1 X125.99 Y149.018 E.60034
G1 X123.065 Y148.287 E.10001
G1 X130.867 Y140.485 E.36598
G1 X132.298 Y139.974 E.05042
G1 X139.076 Y146.752 E.31795
G1 X140.245 Y146.459 E.03997
G1 X152.05 Y134.654 E.5538
G1 X152.05 Y135.276 E.02062
G1 X151.576 Y136.224 E.03516
G1 X142.95 Y127.598 E.40463
G1 X142.95 Y128.402 E.02664
G1 X152.05 Y119.302 E.42687
G1 X152.05 Y121.346 E.06779
G1 X142.95 Y112.246 E.42687
G1 X142.95 Y113.05 E.02664
G1 X149.55 Y106.45 E.30959
G1 X151.178 Y106.45 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 3.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X149.55 Y106.45 E-.61876
G1 X149.287 Y106.713 E-.14125
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 16/50
; update layer progress
M73 L16
M991 S0 P15 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z3.4 I-1.186 J-.273 P1  F42000
G1 X142.554 Y135.941 Z3.4
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13743
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z3.6 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z3.6
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z3.6 F4000
            G39.3 S1
            G0 Z3.6 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X136.421 Y138.502 F42000
G1 Z3.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13743
M204 S6000
G1 X137.954 Y137.954 E.05401
G1 X145.216 Y145.216 E.34069
G1 X147.345 Y144.684 E.0728
G1 X149.017 Y141.341 E.12398
G1 X142.95 Y135.274 E.2846
G1 X142.95 Y133.646 E.05401
M204 S10000
G1 X151.178 Y106.45 F42000
G1 F13743
M204 S6000
G1 X149.55 Y106.45 E.05401
G1 X142.95 Y113.05 E.30959
G1 X142.95 Y112.246 E.02664
G1 X152.05 Y121.346 E.42687
G1 X152.05 Y119.302 E.06779
G1 X142.95 Y128.402 E.42687
G1 X142.95 Y127.598 E.02664
G1 X151.576 Y136.224 E.40463
G1 X152.05 Y135.276 E.03516
G1 X152.05 Y134.654 E.02062
G1 X140.245 Y146.459 E.5538
G1 X139.076 Y146.752 E.03997
G1 X132.298 Y139.974 E.31795
G1 X130.867 Y140.485 E.05042
G1 X123.065 Y148.287 E.36598
M73 P58 R8
G1 X125.99 Y149.018 E.10001
G1 X113.193 Y136.221 E.60034
G1 X113.05 Y136.17 E.00505
G1 X113.05 Y136.078 E.00306
G1 X103.95 Y126.978 E.42687
G1 X103.95 Y129.022 E.06779
G1 X113.05 Y119.922 E.42687
G1 X113.05 Y120.726 E.02664
G1 X103.95 Y111.626 E.42687
G1 X103.95 Y113.67 E.06779
G1 X111.17 Y106.45 E.33869
G1 X106.45 Y106.45 E.15656
G1 X113.05 Y113.05 E.30959
G1 X113.05 Y112.247 E.02664
G1 X103.95 Y121.346 E.42687
G1 X103.95 Y119.302 E.06779
G1 X113.05 Y128.402 E.42687
G1 X113.05 Y127.598 E.02664
G1 X104.424 Y136.224 E.40463
G1 X103.95 Y135.276 E.03516
G1 X103.95 Y134.654 E.02062
G1 X115.755 Y146.459 E.5538
G1 X116.924 Y146.752 E.03997
G1 X123.702 Y139.974 E.31795
M73 P58 R7
G1 X125.133 Y140.485 E.05042
G1 X132.935 Y148.287 E.36598
G1 X130.01 Y149.018 E.10001
G1 X142.807 Y136.221 E.60034
G1 X142.95 Y136.17 E.00505
G1 X142.95 Y136.078 E.00306
G1 X152.05 Y126.978 E.42687
G1 X152.05 Y129.022 E.06779
G1 X142.95 Y119.922 E.42687
G1 X142.95 Y120.726 E.02664
G1 X152.05 Y111.626 E.42687
G1 X152.05 Y113.67 E.06779
G1 X144.83 Y106.45 E.33869
G1 X143.202 Y106.45 E.05401
; WIPE_START
G1 F15476.087
G1 X144.83 Y106.45 E-.61876
G1 X145.093 Y106.713 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X139.25 Y111.624 Z3.6 F42000
G1 X113.05 Y133.646 Z3.6
G1 Z3.2
G1 E.8 F1800
G1 F13743
M204 S6000
G1 X113.05 Y135.274 E.05401
G1 X106.983 Y141.341 E.2846
G1 X108.655 Y144.684 E.12398
G1 X110.784 Y145.216 E.0728
G1 X118.046 Y137.954 E.34069
G1 X119.579 Y138.502 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 3.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X118.046 Y137.954 E-.61876
G1 X117.783 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 17/50
; update layer progress
M73 L17
M991 S0 P16 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z3.6 I.111 J1.212 P1  F42000
G1 X142.554 Y135.941 Z3.6
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13882
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z3.8 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z3.8
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z3.8 F4000
            G39.3 S1
            G0 Z3.8 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.95 Y133.646 F42000
G1 Z3.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13882
M204 S6000
G1 X142.95 Y135.274 E.05401
G1 X149.017 Y141.341 E.2846
G1 X147.345 Y144.684 E.12398
G1 X145.216 Y145.216 E.0728
G1 X137.954 Y137.954 E.34069
G1 X136.421 Y138.502 E.05401
; WIPE_START
G1 F15476.087
G1 X137.954 Y137.954 E-.61876
G1 X138.217 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.585 Y138.334 Z3.8 F42000
G1 X119.579 Y138.502 Z3.8
G1 Z3.4
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X118.046 Y137.954 E.05401
G1 X110.784 Y145.216 E.34069
G1 X108.655 Y144.684 E.0728
G1 X106.983 Y141.341 E.12398
G1 X113.05 Y135.274 E.2846
G1 X113.05 Y133.646 E.05401
; WIPE_START
G1 F15476.087
G1 X113.05 Y135.274 E-.61876
G1 X112.787 Y135.537 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.303 Y130.262 Z3.8 F42000
G1 X143.202 Y106.45 Z3.8
G1 Z3.4
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X144.83 Y106.45 E.05401
G1 X152.05 Y113.67 E.33869
G1 X152.05 Y111.626 E.06779
G1 X142.95 Y120.726 E.42687
G1 X142.95 Y119.922 E.02664
G1 X152.05 Y129.022 E.42687
G1 X152.05 Y126.978 E.06779
G1 X142.95 Y136.078 E.42687
G1 X142.95 Y136.17 E.00306
G1 X142.807 Y136.221 E.00505
G1 X130.01 Y149.018 E.60034
G1 X132.935 Y148.287 E.10001
M73 P59 R7
G1 X125.133 Y140.485 E.36598
G1 X123.702 Y139.974 E.05042
G1 X116.924 Y146.752 E.31795
G1 X115.755 Y146.459 E.03997
G1 X103.95 Y134.654 E.5538
G1 X103.95 Y135.276 E.02062
G1 X104.424 Y136.224 E.03516
G1 X113.05 Y127.598 E.40463
G1 X113.05 Y128.402 E.02664
G1 X103.95 Y119.302 E.42687
G1 X103.95 Y121.346 E.06779
G1 X113.05 Y112.247 E.42687
G1 X113.05 Y113.05 E.02664
G1 X106.45 Y106.45 E.30959
G1 X111.17 Y106.45 E.15656
G1 X103.95 Y113.67 E.33869
G1 X103.95 Y111.626 E.06779
G1 X113.05 Y120.726 E.42687
G1 X113.05 Y119.922 E.02664
G1 X103.95 Y129.022 E.42687
G1 X103.95 Y126.978 E.06779
G1 X113.05 Y136.078 E.42687
G1 X113.05 Y136.17 E.00306
G1 X113.193 Y136.221 E.00505
G1 X125.99 Y149.018 E.60034
G1 X123.065 Y148.287 E.10001
G1 X130.867 Y140.485 E.36598
G1 X132.298 Y139.974 E.05042
G1 X139.076 Y146.752 E.31795
G1 X140.245 Y146.459 E.03997
G1 X152.05 Y134.654 E.5538
G1 X152.05 Y135.276 E.02062
G1 X151.576 Y136.224 E.03516
G1 X142.95 Y127.598 E.40463
G1 X142.95 Y128.402 E.02664
G1 X152.05 Y119.302 E.42687
G1 X152.05 Y121.346 E.06779
G1 X142.95 Y112.246 E.42687
G1 X142.95 Y113.05 E.02664
G1 X149.55 Y106.45 E.30959
G1 X151.178 Y106.45 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 3.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X149.55 Y106.45 E-.61876
G1 X149.287 Y106.713 E-.14125
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 18/50
; update layer progress
M73 L18
M991 S0 P17 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z3.8 I-1.186 J-.273 P1  F42000
G1 X142.554 Y135.941 Z3.8
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13743
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z4 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z4
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z4 F4000
            G39.3 S1
            G0 Z4 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X136.421 Y138.502 F42000
G1 Z3.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13743
M204 S6000
G1 X137.954 Y137.954 E.05401
G1 X145.216 Y145.216 E.34069
G1 X147.345 Y144.684 E.0728
G1 X149.017 Y141.341 E.12398
G1 X142.95 Y135.274 E.2846
G1 X142.95 Y133.646 E.05401
M204 S10000
G1 X151.178 Y106.45 F42000
G1 F13743
M204 S6000
G1 X149.55 Y106.45 E.05401
G1 X142.95 Y113.05 E.30959
G1 X142.95 Y112.246 E.02664
G1 X152.05 Y121.346 E.42687
G1 X152.05 Y119.302 E.06779
G1 X142.95 Y128.402 E.42687
G1 X142.95 Y127.598 E.02664
G1 X151.576 Y136.224 E.40463
G1 X152.05 Y135.276 E.03516
G1 X152.05 Y134.654 E.02062
G1 X140.245 Y146.459 E.5538
G1 X139.076 Y146.752 E.03997
G1 X132.298 Y139.974 E.31795
G1 X130.867 Y140.485 E.05042
G1 X123.065 Y148.287 E.36598
G1 X125.99 Y149.018 E.10001
G1 X113.193 Y136.221 E.60034
G1 X113.05 Y136.17 E.00505
G1 X113.05 Y136.078 E.00306
G1 X103.95 Y126.978 E.42687
G1 X103.95 Y129.022 E.06779
G1 X113.05 Y119.922 E.42687
G1 X113.05 Y120.726 E.02664
G1 X103.95 Y111.626 E.42687
G1 X103.95 Y113.67 E.06779
G1 X111.17 Y106.45 E.33869
G1 X106.45 Y106.45 E.15656
G1 X113.05 Y113.05 E.30959
G1 X113.05 Y112.247 E.02664
G1 X103.95 Y121.346 E.42687
G1 X103.95 Y119.302 E.06779
G1 X113.05 Y128.402 E.42687
G1 X113.05 Y127.598 E.02664
G1 X104.424 Y136.224 E.40463
G1 X103.95 Y135.276 E.03516
G1 X103.95 Y134.654 E.02062
G1 X115.755 Y146.459 E.5538
G1 X116.924 Y146.752 E.03997
G1 X123.702 Y139.974 E.31795
G1 X125.133 Y140.485 E.05042
G1 X132.935 Y148.287 E.36598
G1 X130.01 Y149.018 E.10001
G1 X142.807 Y136.221 E.60034
G1 X142.95 Y136.17 E.00505
M73 P60 R7
G1 X142.95 Y136.078 E.00306
G1 X152.05 Y126.978 E.42687
G1 X152.05 Y129.022 E.06779
G1 X142.95 Y119.922 E.42687
G1 X142.95 Y120.726 E.02664
G1 X152.05 Y111.626 E.42687
G1 X152.05 Y113.67 E.06779
G1 X144.83 Y106.45 E.33869
G1 X143.202 Y106.45 E.05401
; WIPE_START
G1 F15476.087
G1 X144.83 Y106.45 E-.61876
G1 X145.093 Y106.713 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X139.25 Y111.624 Z4 F42000
G1 X113.05 Y133.646 Z4
G1 Z3.6
G1 E.8 F1800
G1 F13743
M204 S6000
G1 X113.05 Y135.274 E.05401
G1 X106.983 Y141.341 E.2846
G1 X108.655 Y144.684 E.12398
G1 X110.784 Y145.216 E.0728
G1 X118.046 Y137.954 E.34069
G1 X119.579 Y138.502 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 3.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X118.046 Y137.954 E-.61876
G1 X117.783 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 19/50
; update layer progress
M73 L19
M991 S0 P18 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z4 I.111 J1.212 P1  F42000
G1 X142.554 Y135.941 Z4
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13882
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z4.2 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z4.2
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z4.2 F4000
            G39.3 S1
            G0 Z4.2 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.95 Y133.646 F42000
G1 Z3.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13882
M204 S6000
G1 X142.95 Y135.274 E.05401
G1 X149.017 Y141.341 E.2846
G1 X147.345 Y144.684 E.12398
G1 X145.216 Y145.216 E.0728
G1 X137.954 Y137.954 E.34069
G1 X136.421 Y138.502 E.05401
; WIPE_START
G1 F15476.087
G1 X137.954 Y137.954 E-.61876
G1 X138.217 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.585 Y138.334 Z4.2 F42000
G1 X119.579 Y138.502 Z4.2
G1 Z3.8
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X118.046 Y137.954 E.05401
G1 X110.784 Y145.216 E.34069
G1 X108.655 Y144.684 E.0728
G1 X106.983 Y141.341 E.12398
G1 X113.05 Y135.274 E.2846
G1 X113.05 Y133.646 E.05401
; WIPE_START
G1 F15476.087
G1 X113.05 Y135.274 E-.61876
G1 X112.787 Y135.537 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.303 Y130.262 Z4.2 F42000
G1 X143.202 Y106.45 Z4.2
G1 Z3.8
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X144.83 Y106.45 E.05401
G1 X152.05 Y113.67 E.33869
G1 X152.05 Y111.626 E.06779
G1 X142.95 Y120.726 E.42687
G1 X142.95 Y119.922 E.02664
G1 X152.05 Y129.022 E.42687
G1 X152.05 Y126.978 E.06779
G1 X142.95 Y136.078 E.42687
G1 X142.95 Y136.17 E.00306
G1 X142.807 Y136.221 E.00505
G1 X130.01 Y149.018 E.60034
G1 X132.935 Y148.287 E.10001
G1 X125.133 Y140.485 E.36598
G1 X123.702 Y139.974 E.05042
G1 X116.924 Y146.752 E.31795
G1 X115.755 Y146.459 E.03997
G1 X103.95 Y134.654 E.5538
G1 X103.95 Y135.276 E.02062
G1 X104.424 Y136.224 E.03516
G1 X113.05 Y127.598 E.40463
G1 X113.05 Y128.402 E.02664
G1 X103.95 Y119.302 E.42687
G1 X103.95 Y121.346 E.06779
G1 X113.05 Y112.247 E.42687
G1 X113.05 Y113.05 E.02664
G1 X106.45 Y106.45 E.30959
G1 X111.17 Y106.45 E.15656
G1 X103.95 Y113.67 E.33869
G1 X103.95 Y111.626 E.06779
G1 X113.05 Y120.726 E.42687
G1 X113.05 Y119.922 E.02664
G1 X103.95 Y129.022 E.42687
G1 X103.95 Y126.978 E.06779
G1 X113.05 Y136.078 E.42687
G1 X113.05 Y136.17 E.00306
G1 X113.193 Y136.221 E.00505
G1 X125.99 Y149.018 E.60034
G1 X123.065 Y148.287 E.10001
G1 X130.867 Y140.485 E.36598
G1 X132.298 Y139.974 E.05042
G1 X139.076 Y146.752 E.31795
G1 X140.245 Y146.459 E.03997
G1 X152.05 Y134.654 E.5538
G1 X152.05 Y135.276 E.02062
G1 X151.576 Y136.224 E.03516
G1 X142.95 Y127.598 E.40463
G1 X142.95 Y128.402 E.02664
G1 X152.05 Y119.302 E.42687
G1 X152.05 Y121.346 E.06779
G1 X142.95 Y112.246 E.42687
G1 X142.95 Y113.05 E.02664
G1 X149.55 Y106.45 E.30959
G1 X151.178 Y106.45 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X149.55 Y106.45 E-.61876
G1 X149.287 Y106.713 E-.14125
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 20/50
; update layer progress
M73 L20
M991 S0 P19 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z4.2 I-1.186 J-.273 P1  F42000
M73 P61 R7
G1 X142.554 Y135.941 Z4.2
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13743
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z4.4 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z4.4
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z4.4 F4000
            G39.3 S1
            G0 Z4.4 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X136.421 Y138.502 F42000
G1 Z4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13743
M204 S6000
G1 X137.954 Y137.954 E.05401
G1 X145.216 Y145.216 E.34069
G1 X147.345 Y144.684 E.0728
G1 X149.017 Y141.341 E.12398
G1 X142.95 Y135.274 E.2846
G1 X142.95 Y133.646 E.05401
M204 S10000
G1 X151.178 Y106.45 F42000
G1 F13743
M204 S6000
G1 X149.55 Y106.45 E.05401
G1 X142.95 Y113.05 E.30959
G1 X142.95 Y112.246 E.02664
G1 X152.05 Y121.346 E.42687
G1 X152.05 Y119.302 E.06779
G1 X142.95 Y128.402 E.42687
G1 X142.95 Y127.598 E.02664
G1 X151.576 Y136.224 E.40463
G1 X152.05 Y135.276 E.03516
G1 X152.05 Y134.654 E.02062
G1 X140.245 Y146.459 E.5538
G1 X139.076 Y146.752 E.03997
G1 X132.298 Y139.974 E.31795
G1 X130.867 Y140.485 E.05042
G1 X123.065 Y148.287 E.36598
G1 X125.99 Y149.018 E.10001
G1 X113.193 Y136.221 E.60034
G1 X113.05 Y136.17 E.00505
G1 X113.05 Y136.078 E.00306
G1 X103.95 Y126.978 E.42687
G1 X103.95 Y129.022 E.06779
G1 X113.05 Y119.922 E.42687
G1 X113.05 Y120.726 E.02664
G1 X103.95 Y111.626 E.42687
G1 X103.95 Y113.67 E.06779
G1 X111.17 Y106.45 E.33869
G1 X106.45 Y106.45 E.15656
G1 X113.05 Y113.05 E.30959
G1 X113.05 Y112.247 E.02664
G1 X103.95 Y121.346 E.42687
G1 X103.95 Y119.302 E.06779
G1 X113.05 Y128.402 E.42687
G1 X113.05 Y127.598 E.02664
G1 X104.424 Y136.224 E.40463
G1 X103.95 Y135.276 E.03516
G1 X103.95 Y134.654 E.02062
G1 X115.755 Y146.459 E.5538
G1 X116.924 Y146.752 E.03997
G1 X123.702 Y139.974 E.31795
G1 X125.133 Y140.485 E.05042
G1 X132.935 Y148.287 E.36598
G1 X130.01 Y149.018 E.10001
G1 X142.807 Y136.221 E.60034
G1 X142.95 Y136.17 E.00505
G1 X142.95 Y136.078 E.00306
G1 X152.05 Y126.978 E.42687
G1 X152.05 Y129.022 E.06779
G1 X142.95 Y119.922 E.42687
G1 X142.95 Y120.726 E.02664
G1 X152.05 Y111.626 E.42687
G1 X152.05 Y113.67 E.06779
G1 X144.83 Y106.45 E.33869
G1 X143.202 Y106.45 E.05401
; WIPE_START
G1 F15476.087
G1 X144.83 Y106.45 E-.61876
G1 X145.093 Y106.713 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X139.25 Y111.624 Z4.4 F42000
G1 X113.05 Y133.646 Z4.4
G1 Z4
G1 E.8 F1800
G1 F13743
M204 S6000
G1 X113.05 Y135.274 E.05401
G1 X106.983 Y141.341 E.2846
G1 X108.655 Y144.684 E.12398
G1 X110.784 Y145.216 E.0728
G1 X118.046 Y137.954 E.34069
G1 X119.579 Y138.502 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 4.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X118.046 Y137.954 E-.61876
G1 X117.783 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 21/50
; update layer progress
M73 L21
M991 S0 P20 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z4.4 I.111 J1.212 P1  F42000
G1 X142.554 Y135.941 Z4.4
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13882
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
M73 P62 R7
G1 E-.04 F1800
M204 S10000
G17
G3 Z4.6 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z4.6
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z4.6 F4000
            G39.3 S1
            G0 Z4.6 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.95 Y133.646 F42000
G1 Z4.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13882
M204 S6000
G1 X142.95 Y135.274 E.05401
G1 X149.017 Y141.341 E.2846
G1 X147.345 Y144.684 E.12398
G1 X145.216 Y145.216 E.0728
G1 X137.954 Y137.954 E.34069
G1 X136.421 Y138.502 E.05401
; WIPE_START
G1 F15476.087
G1 X137.954 Y137.954 E-.61876
G1 X138.217 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.585 Y138.334 Z4.6 F42000
G1 X119.579 Y138.502 Z4.6
G1 Z4.2
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X118.046 Y137.954 E.05401
G1 X110.784 Y145.216 E.34069
G1 X108.655 Y144.684 E.0728
G1 X106.983 Y141.341 E.12398
G1 X113.05 Y135.274 E.2846
G1 X113.05 Y133.646 E.05401
; WIPE_START
G1 F15476.087
G1 X113.05 Y135.274 E-.61876
G1 X112.787 Y135.537 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.303 Y130.262 Z4.6 F42000
G1 X143.202 Y106.45 Z4.6
G1 Z4.2
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X144.83 Y106.45 E.05401
G1 X152.05 Y113.67 E.33869
G1 X152.05 Y111.626 E.06779
G1 X142.95 Y120.726 E.42687
G1 X142.95 Y119.922 E.02664
G1 X152.05 Y129.022 E.42687
G1 X152.05 Y126.978 E.06779
G1 X142.95 Y136.078 E.42687
G1 X142.95 Y136.17 E.00306
G1 X142.807 Y136.221 E.00505
G1 X130.01 Y149.018 E.60034
G1 X132.935 Y148.287 E.10001
G1 X125.133 Y140.485 E.36598
G1 X123.702 Y139.974 E.05042
G1 X116.924 Y146.752 E.31795
G1 X115.755 Y146.459 E.03997
G1 X103.95 Y134.654 E.5538
G1 X103.95 Y135.276 E.02062
G1 X104.424 Y136.224 E.03516
G1 X113.05 Y127.598 E.40463
G1 X113.05 Y128.402 E.02664
G1 X103.95 Y119.302 E.42687
G1 X103.95 Y121.346 E.06779
G1 X113.05 Y112.247 E.42687
G1 X113.05 Y113.05 E.02664
G1 X106.45 Y106.45 E.30959
G1 X111.17 Y106.45 E.15656
G1 X103.95 Y113.67 E.33869
G1 X103.95 Y111.626 E.06779
G1 X113.05 Y120.726 E.42687
G1 X113.05 Y119.922 E.02664
G1 X103.95 Y129.022 E.42687
G1 X103.95 Y126.978 E.06779
G1 X113.05 Y136.078 E.42687
G1 X113.05 Y136.17 E.00306
G1 X113.193 Y136.221 E.00505
G1 X125.99 Y149.018 E.60034
G1 X123.065 Y148.287 E.10001
G1 X130.867 Y140.485 E.36598
G1 X132.298 Y139.974 E.05042
G1 X139.076 Y146.752 E.31795
G1 X140.245 Y146.459 E.03997
G1 X152.05 Y134.654 E.5538
G1 X152.05 Y135.276 E.02062
G1 X151.576 Y136.224 E.03516
G1 X142.95 Y127.598 E.40463
G1 X142.95 Y128.402 E.02664
G1 X152.05 Y119.302 E.42687
G1 X152.05 Y121.346 E.06779
G1 X142.95 Y112.246 E.42687
G1 X142.95 Y113.05 E.02664
G1 X149.55 Y106.45 E.30959
G1 X151.178 Y106.45 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 4.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X149.55 Y106.45 E-.61876
G1 X149.287 Y106.713 E-.14125
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 22/50
; update layer progress
M73 L22
M991 S0 P21 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z4.6 I-1.186 J-.273 P1  F42000
G1 X142.554 Y135.941 Z4.6
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13743
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z4.8 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z4.8
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z4.8 F4000
            G39.3 S1
            G0 Z4.8 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X136.421 Y138.502 F42000
G1 Z4.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13743
M204 S6000
G1 X137.954 Y137.954 E.05401
G1 X145.216 Y145.216 E.34069
G1 X147.345 Y144.684 E.0728
G1 X149.017 Y141.341 E.12398
G1 X142.95 Y135.274 E.2846
G1 X142.95 Y133.646 E.05401
M204 S10000
G1 X151.178 Y106.45 F42000
G1 F13743
M204 S6000
G1 X149.55 Y106.45 E.05401
G1 X142.95 Y113.05 E.30959
G1 X142.95 Y112.246 E.02664
G1 X152.05 Y121.346 E.42687
G1 X152.05 Y119.302 E.06779
G1 X142.95 Y128.402 E.42687
G1 X142.95 Y127.598 E.02664
G1 X151.576 Y136.224 E.40463
G1 X152.05 Y135.276 E.03516
G1 X152.05 Y134.654 E.02062
G1 X140.245 Y146.459 E.5538
G1 X139.076 Y146.752 E.03997
G1 X132.298 Y139.974 E.31795
G1 X130.867 Y140.485 E.05042
G1 X123.065 Y148.287 E.36598
G1 X125.99 Y149.018 E.10001
G1 X113.193 Y136.221 E.60034
G1 X113.05 Y136.17 E.00505
G1 X113.05 Y136.078 E.00306
G1 X103.95 Y126.978 E.42687
G1 X103.95 Y129.022 E.06779
G1 X113.05 Y119.922 E.42687
G1 X113.05 Y120.726 E.02664
M73 P63 R7
G1 X103.95 Y111.626 E.42687
G1 X103.95 Y113.67 E.06779
G1 X111.17 Y106.45 E.33869
G1 X106.45 Y106.45 E.15656
G1 X113.05 Y113.05 E.30959
G1 X113.05 Y112.247 E.02664
G1 X103.95 Y121.346 E.42687
G1 X103.95 Y119.302 E.06779
G1 X113.05 Y128.402 E.42687
G1 X113.05 Y127.598 E.02664
G1 X104.424 Y136.224 E.40463
G1 X103.95 Y135.276 E.03516
G1 X103.95 Y134.654 E.02062
G1 X115.755 Y146.459 E.5538
G1 X116.924 Y146.752 E.03997
G1 X123.702 Y139.974 E.31795
G1 X125.133 Y140.485 E.05042
G1 X132.935 Y148.287 E.36598
G1 X130.01 Y149.018 E.10001
G1 X142.807 Y136.221 E.60034
G1 X142.95 Y136.17 E.00505
G1 X142.95 Y136.078 E.00306
G1 X152.05 Y126.978 E.42687
G1 X152.05 Y129.022 E.06779
G1 X142.95 Y119.922 E.42687
G1 X142.95 Y120.726 E.02664
G1 X152.05 Y111.626 E.42687
G1 X152.05 Y113.67 E.06779
G1 X144.83 Y106.45 E.33869
G1 X143.202 Y106.45 E.05401
; WIPE_START
G1 F15476.087
G1 X144.83 Y106.45 E-.61876
G1 X145.093 Y106.713 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X139.25 Y111.624 Z4.8 F42000
G1 X113.05 Y133.646 Z4.8
G1 Z4.4
G1 E.8 F1800
G1 F13743
M204 S6000
G1 X113.05 Y135.274 E.05401
G1 X106.983 Y141.341 E.2846
G1 X108.655 Y144.684 E.12398
G1 X110.784 Y145.216 E.0728
G1 X118.046 Y137.954 E.34069
G1 X119.579 Y138.502 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 4.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X118.046 Y137.954 E-.61876
G1 X117.783 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 23/50
; update layer progress
M73 L23
M991 S0 P22 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
M73 P63 R6
G3 Z4.8 I.111 J1.212 P1  F42000
G1 X142.554 Y135.941 Z4.8
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13882
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z5 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z5
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z5 F4000
            G39.3 S1
            G0 Z5 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.95 Y133.646 F42000
G1 Z4.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13882
M204 S6000
G1 X142.95 Y135.274 E.05401
G1 X149.017 Y141.341 E.2846
G1 X147.345 Y144.684 E.12398
G1 X145.216 Y145.216 E.0728
G1 X137.954 Y137.954 E.34069
G1 X136.421 Y138.502 E.05401
; WIPE_START
G1 F15476.087
G1 X137.954 Y137.954 E-.61876
G1 X138.217 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.585 Y138.334 Z5 F42000
G1 X119.579 Y138.502 Z5
G1 Z4.6
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X118.046 Y137.954 E.05401
G1 X110.784 Y145.216 E.34069
G1 X108.655 Y144.684 E.0728
G1 X106.983 Y141.341 E.12398
G1 X113.05 Y135.274 E.2846
G1 X113.05 Y133.646 E.05401
; WIPE_START
G1 F15476.087
G1 X113.05 Y135.274 E-.61876
G1 X112.787 Y135.537 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.303 Y130.262 Z5 F42000
G1 X143.202 Y106.45 Z5
G1 Z4.6
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X144.83 Y106.45 E.05401
G1 X152.05 Y113.67 E.33869
G1 X152.05 Y111.626 E.06779
G1 X142.95 Y120.726 E.42687
G1 X142.95 Y119.922 E.02664
G1 X152.05 Y129.022 E.42687
G1 X152.05 Y126.978 E.06779
G1 X142.95 Y136.078 E.42687
G1 X142.95 Y136.17 E.00306
G1 X142.807 Y136.221 E.00505
G1 X130.01 Y149.018 E.60034
G1 X132.935 Y148.287 E.10001
G1 X125.133 Y140.485 E.36598
G1 X123.702 Y139.974 E.05042
G1 X116.924 Y146.752 E.31795
G1 X115.755 Y146.459 E.03997
G1 X103.95 Y134.654 E.5538
G1 X103.95 Y135.276 E.02062
G1 X104.424 Y136.224 E.03516
G1 X113.05 Y127.598 E.40463
G1 X113.05 Y128.402 E.02664
M73 P64 R6
G1 X103.95 Y119.302 E.42687
G1 X103.95 Y121.346 E.06779
G1 X113.05 Y112.247 E.42687
G1 X113.05 Y113.05 E.02664
G1 X106.45 Y106.45 E.30959
G1 X111.17 Y106.45 E.15656
G1 X103.95 Y113.67 E.33869
G1 X103.95 Y111.626 E.06779
G1 X113.05 Y120.726 E.42687
G1 X113.05 Y119.922 E.02664
G1 X103.95 Y129.022 E.42687
G1 X103.95 Y126.978 E.06779
G1 X113.05 Y136.078 E.42687
G1 X113.05 Y136.17 E.00306
G1 X113.193 Y136.221 E.00505
G1 X125.99 Y149.018 E.60034
G1 X123.065 Y148.287 E.10001
G1 X130.867 Y140.485 E.36598
G1 X132.298 Y139.974 E.05042
G1 X139.076 Y146.752 E.31795
G1 X140.245 Y146.459 E.03997
G1 X152.05 Y134.654 E.5538
G1 X152.05 Y135.276 E.02062
G1 X151.576 Y136.224 E.03516
G1 X142.95 Y127.598 E.40463
G1 X142.95 Y128.402 E.02664
G1 X152.05 Y119.302 E.42687
G1 X152.05 Y121.346 E.06779
G1 X142.95 Y112.246 E.42687
G1 X142.95 Y113.05 E.02664
G1 X149.55 Y106.45 E.30959
G1 X151.178 Y106.45 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 4.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X149.55 Y106.45 E-.61876
G1 X149.287 Y106.713 E-.14125
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 24/50
; update layer progress
M73 L24
M991 S0 P23 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z5 I-1.186 J-.273 P1  F42000
G1 X142.554 Y135.941 Z5
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13743
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z5.2 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z5.2
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z5.2 F4000
            G39.3 S1
            G0 Z5.2 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X136.421 Y138.502 F42000
G1 Z4.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13743
M204 S6000
G1 X137.954 Y137.954 E.05401
G1 X145.216 Y145.216 E.34069
G1 X147.345 Y144.684 E.0728
G1 X149.017 Y141.341 E.12398
G1 X142.95 Y135.274 E.2846
G1 X142.95 Y133.646 E.05401
M204 S10000
G1 X151.178 Y106.45 F42000
G1 F13743
M204 S6000
G1 X149.55 Y106.45 E.05401
G1 X142.95 Y113.05 E.30959
G1 X142.95 Y112.246 E.02664
G1 X152.05 Y121.346 E.42687
G1 X152.05 Y119.302 E.06779
G1 X142.95 Y128.402 E.42687
G1 X142.95 Y127.598 E.02664
G1 X151.576 Y136.224 E.40463
G1 X152.05 Y135.276 E.03516
G1 X152.05 Y134.654 E.02062
G1 X140.245 Y146.459 E.5538
G1 X139.076 Y146.752 E.03997
G1 X132.298 Y139.974 E.31795
G1 X130.867 Y140.485 E.05042
G1 X123.065 Y148.287 E.36598
G1 X125.99 Y149.018 E.10001
G1 X113.193 Y136.221 E.60034
G1 X113.05 Y136.17 E.00505
G1 X113.05 Y136.078 E.00306
G1 X103.95 Y126.978 E.42687
G1 X103.95 Y129.022 E.06779
G1 X113.05 Y119.922 E.42687
G1 X113.05 Y120.726 E.02664
G1 X103.95 Y111.626 E.42687
G1 X103.95 Y113.67 E.06779
G1 X111.17 Y106.45 E.33869
G1 X106.45 Y106.45 E.15656
G1 X113.05 Y113.05 E.30959
G1 X113.05 Y112.247 E.02664
G1 X103.95 Y121.346 E.42687
G1 X103.95 Y119.302 E.06779
G1 X113.05 Y128.402 E.42687
G1 X113.05 Y127.598 E.02664
G1 X104.424 Y136.224 E.40463
G1 X103.95 Y135.276 E.03516
G1 X103.95 Y134.654 E.02062
G1 X115.755 Y146.459 E.5538
G1 X116.924 Y146.752 E.03997
G1 X123.702 Y139.974 E.31795
G1 X125.133 Y140.485 E.05042
G1 X132.935 Y148.287 E.36598
G1 X130.01 Y149.018 E.10001
G1 X142.807 Y136.221 E.60034
G1 X142.95 Y136.17 E.00505
G1 X142.95 Y136.078 E.00306
G1 X152.05 Y126.978 E.42687
G1 X152.05 Y129.022 E.06779
G1 X142.95 Y119.922 E.42687
G1 X142.95 Y120.726 E.02664
G1 X152.05 Y111.626 E.42687
G1 X152.05 Y113.67 E.06779
G1 X144.83 Y106.45 E.33869
G1 X143.202 Y106.45 E.05401
; WIPE_START
G1 F15476.087
G1 X144.83 Y106.45 E-.61876
M73 P65 R6
G1 X145.093 Y106.713 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X139.25 Y111.624 Z5.2 F42000
G1 X113.05 Y133.646 Z5.2
G1 Z4.8
G1 E.8 F1800
G1 F13743
M204 S6000
G1 X113.05 Y135.274 E.05401
G1 X106.983 Y141.341 E.2846
G1 X108.655 Y144.684 E.12398
G1 X110.784 Y145.216 E.0728
G1 X118.046 Y137.954 E.34069
G1 X119.579 Y138.502 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 5
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X118.046 Y137.954 E-.61876
G1 X117.783 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 25/50
; update layer progress
M73 L25
M991 S0 P24 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z5.2 I.111 J1.212 P1  F42000
G1 X142.554 Y135.941 Z5.2
G1 Z5
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13882
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z5.4 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z5.4
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z5.4 F4000
            G39.3 S1
            G0 Z5.4 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.95 Y133.646 F42000
G1 Z5
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13882
M204 S6000
G1 X142.95 Y135.274 E.05401
G1 X149.017 Y141.341 E.2846
G1 X147.345 Y144.684 E.12398
G1 X145.216 Y145.216 E.0728
G1 X137.954 Y137.954 E.34069
G1 X136.421 Y138.502 E.05401
; WIPE_START
G1 F15476.087
G1 X137.954 Y137.954 E-.61876
G1 X138.217 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.585 Y138.334 Z5.4 F42000
G1 X119.579 Y138.502 Z5.4
G1 Z5
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X118.046 Y137.954 E.05401
G1 X110.784 Y145.216 E.34069
G1 X108.655 Y144.684 E.0728
G1 X106.983 Y141.341 E.12398
G1 X113.05 Y135.274 E.2846
G1 X113.05 Y133.646 E.05401
; WIPE_START
G1 F15476.087
G1 X113.05 Y135.274 E-.61876
G1 X112.787 Y135.537 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.303 Y130.262 Z5.4 F42000
G1 X143.202 Y106.45 Z5.4
G1 Z5
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X144.83 Y106.45 E.05401
G1 X152.05 Y113.67 E.33869
G1 X152.05 Y111.626 E.06779
G1 X142.95 Y120.726 E.42687
G1 X142.95 Y119.922 E.02664
G1 X152.05 Y129.022 E.42687
G1 X152.05 Y126.978 E.06779
G1 X142.95 Y136.078 E.42687
G1 X142.95 Y136.17 E.00306
G1 X142.807 Y136.221 E.00505
G1 X130.01 Y149.018 E.60034
G1 X132.935 Y148.287 E.10001
G1 X125.133 Y140.485 E.36598
G1 X123.702 Y139.974 E.05042
G1 X116.924 Y146.752 E.31795
G1 X115.755 Y146.459 E.03997
G1 X103.95 Y134.654 E.5538
G1 X103.95 Y135.276 E.02062
G1 X104.424 Y136.224 E.03516
G1 X113.05 Y127.598 E.40463
G1 X113.05 Y128.402 E.02664
G1 X103.95 Y119.302 E.42687
G1 X103.95 Y121.346 E.06779
G1 X113.05 Y112.247 E.42687
G1 X113.05 Y113.05 E.02664
G1 X106.45 Y106.45 E.30959
G1 X111.17 Y106.45 E.15656
G1 X103.95 Y113.67 E.33869
G1 X103.95 Y111.626 E.06779
G1 X113.05 Y120.726 E.42687
G1 X113.05 Y119.922 E.02664
G1 X103.95 Y129.022 E.42687
G1 X103.95 Y126.978 E.06779
G1 X113.05 Y136.078 E.42687
G1 X113.05 Y136.17 E.00306
G1 X113.193 Y136.221 E.00505
G1 X125.99 Y149.018 E.60034
G1 X123.065 Y148.287 E.10001
G1 X130.867 Y140.485 E.36598
G1 X132.298 Y139.974 E.05042
G1 X139.076 Y146.752 E.31795
G1 X140.245 Y146.459 E.03997
G1 X152.05 Y134.654 E.5538
G1 X152.05 Y135.276 E.02062
G1 X151.576 Y136.224 E.03516
G1 X142.95 Y127.598 E.40463
G1 X142.95 Y128.402 E.02664
G1 X152.05 Y119.302 E.42687
G1 X152.05 Y121.346 E.06779
G1 X142.95 Y112.246 E.42687
G1 X142.95 Y113.05 E.02664
G1 X149.55 Y106.45 E.30959
G1 X151.178 Y106.45 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 5.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X149.55 Y106.45 E-.61876
G1 X149.287 Y106.713 E-.14125
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 26/50
; update layer progress
M73 L26
M991 S0 P25 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z5.4 I-1.186 J-.273 P1  F42000
G1 X142.554 Y135.941 Z5.4
M73 P66 R6
G1 Z5.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13743
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z5.6 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z5.6
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z5.6 F4000
            G39.3 S1
            G0 Z5.6 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X136.421 Y138.502 F42000
G1 Z5.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13743
M204 S6000
G1 X137.954 Y137.954 E.05401
G1 X145.216 Y145.216 E.34069
G1 X147.345 Y144.684 E.0728
G1 X149.017 Y141.341 E.12398
G1 X142.95 Y135.274 E.2846
G1 X142.95 Y133.646 E.05401
M204 S10000
G1 X151.178 Y106.45 F42000
G1 F13743
M204 S6000
G1 X149.55 Y106.45 E.05401
G1 X142.95 Y113.05 E.30959
G1 X142.95 Y112.246 E.02664
G1 X152.05 Y121.346 E.42687
G1 X152.05 Y119.302 E.06779
G1 X142.95 Y128.402 E.42687
G1 X142.95 Y127.598 E.02664
G1 X151.576 Y136.224 E.40463
G1 X152.05 Y135.276 E.03516
G1 X152.05 Y134.654 E.02062
G1 X140.245 Y146.459 E.5538
G1 X139.076 Y146.752 E.03997
G1 X132.298 Y139.974 E.31795
G1 X130.867 Y140.485 E.05042
G1 X123.065 Y148.287 E.36598
G1 X125.99 Y149.018 E.10001
G1 X113.193 Y136.221 E.60034
G1 X113.05 Y136.17 E.00505
G1 X113.05 Y136.078 E.00306
G1 X103.95 Y126.978 E.42687
G1 X103.95 Y129.022 E.06779
G1 X113.05 Y119.922 E.42687
G1 X113.05 Y120.726 E.02664
G1 X103.95 Y111.626 E.42687
G1 X103.95 Y113.67 E.06779
G1 X111.17 Y106.45 E.33869
G1 X106.45 Y106.45 E.15656
G1 X113.05 Y113.05 E.30959
G1 X113.05 Y112.247 E.02664
G1 X103.95 Y121.346 E.42687
G1 X103.95 Y119.302 E.06779
G1 X113.05 Y128.402 E.42687
G1 X113.05 Y127.598 E.02664
G1 X104.424 Y136.224 E.40463
G1 X103.95 Y135.276 E.03516
G1 X103.95 Y134.654 E.02062
G1 X115.755 Y146.459 E.5538
G1 X116.924 Y146.752 E.03997
G1 X123.702 Y139.974 E.31795
G1 X125.133 Y140.485 E.05042
G1 X132.935 Y148.287 E.36598
G1 X130.01 Y149.018 E.10001
G1 X142.807 Y136.221 E.60034
G1 X142.95 Y136.17 E.00505
G1 X142.95 Y136.078 E.00306
G1 X152.05 Y126.978 E.42687
G1 X152.05 Y129.022 E.06779
G1 X142.95 Y119.922 E.42687
G1 X142.95 Y120.726 E.02664
G1 X152.05 Y111.626 E.42687
G1 X152.05 Y113.67 E.06779
G1 X144.83 Y106.45 E.33869
G1 X143.202 Y106.45 E.05401
; WIPE_START
G1 F15476.087
G1 X144.83 Y106.45 E-.61876
G1 X145.093 Y106.713 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X139.25 Y111.624 Z5.6 F42000
G1 X113.05 Y133.646 Z5.6
G1 Z5.2
G1 E.8 F1800
G1 F13743
M204 S6000
G1 X113.05 Y135.274 E.05401
G1 X106.983 Y141.341 E.2846
G1 X108.655 Y144.684 E.12398
G1 X110.784 Y145.216 E.0728
G1 X118.046 Y137.954 E.34069
G1 X119.579 Y138.502 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 5.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X118.046 Y137.954 E-.61876
G1 X117.783 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 27/50
; update layer progress
M73 L27
M991 S0 P26 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z5.6 I.111 J1.212 P1  F42000
G1 X142.554 Y135.941 Z5.6
G1 Z5.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13882
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z5.8 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z5.8
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
M73 P67 R6
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z5.8 F4000
            G39.3 S1
            G0 Z5.8 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.95 Y133.646 F42000
G1 Z5.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13882
M204 S6000
G1 X142.95 Y135.274 E.05401
G1 X149.017 Y141.341 E.2846
G1 X147.345 Y144.684 E.12398
G1 X145.216 Y145.216 E.0728
G1 X137.954 Y137.954 E.34069
G1 X136.421 Y138.502 E.05401
; WIPE_START
G1 F15476.087
G1 X137.954 Y137.954 E-.61876
G1 X138.217 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.585 Y138.334 Z5.8 F42000
G1 X119.579 Y138.502 Z5.8
G1 Z5.4
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X118.046 Y137.954 E.05401
G1 X110.784 Y145.216 E.34069
G1 X108.655 Y144.684 E.0728
G1 X106.983 Y141.341 E.12398
G1 X113.05 Y135.274 E.2846
G1 X113.05 Y133.646 E.05401
; WIPE_START
G1 F15476.087
G1 X113.05 Y135.274 E-.61876
G1 X112.787 Y135.537 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.303 Y130.262 Z5.8 F42000
G1 X143.202 Y106.45 Z5.8
G1 Z5.4
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X144.83 Y106.45 E.05401
G1 X152.05 Y113.67 E.33869
G1 X152.05 Y111.626 E.06779
G1 X142.95 Y120.726 E.42687
G1 X142.95 Y119.922 E.02664
G1 X152.05 Y129.022 E.42687
G1 X152.05 Y126.978 E.06779
G1 X142.95 Y136.078 E.42687
G1 X142.95 Y136.17 E.00306
G1 X142.807 Y136.221 E.00505
G1 X130.01 Y149.018 E.60034
G1 X132.935 Y148.287 E.10001
G1 X125.133 Y140.485 E.36598
G1 X123.702 Y139.974 E.05042
G1 X116.924 Y146.752 E.31795
G1 X115.755 Y146.459 E.03997
G1 X103.95 Y134.654 E.5538
G1 X103.95 Y135.276 E.02062
G1 X104.424 Y136.224 E.03516
G1 X113.05 Y127.598 E.40463
G1 X113.05 Y128.402 E.02664
G1 X103.95 Y119.302 E.42687
G1 X103.95 Y121.346 E.06779
G1 X113.05 Y112.247 E.42687
G1 X113.05 Y113.05 E.02664
G1 X106.45 Y106.45 E.30959
G1 X111.17 Y106.45 E.15656
G1 X103.95 Y113.67 E.33869
G1 X103.95 Y111.626 E.06779
G1 X113.05 Y120.726 E.42687
G1 X113.05 Y119.922 E.02664
G1 X103.95 Y129.022 E.42687
G1 X103.95 Y126.978 E.06779
G1 X113.05 Y136.078 E.42687
G1 X113.05 Y136.17 E.00306
G1 X113.193 Y136.221 E.00505
G1 X125.99 Y149.018 E.60034
G1 X123.065 Y148.287 E.10001
G1 X130.867 Y140.485 E.36598
G1 X132.298 Y139.974 E.05042
G1 X139.076 Y146.752 E.31795
G1 X140.245 Y146.459 E.03997
G1 X152.05 Y134.654 E.5538
G1 X152.05 Y135.276 E.02062
G1 X151.576 Y136.224 E.03516
G1 X142.95 Y127.598 E.40463
G1 X142.95 Y128.402 E.02664
G1 X152.05 Y119.302 E.42687
G1 X152.05 Y121.346 E.06779
G1 X142.95 Y112.246 E.42687
G1 X142.95 Y113.05 E.02664
G1 X149.55 Y106.45 E.30959
G1 X151.178 Y106.45 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 5.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X149.55 Y106.45 E-.61876
G1 X149.287 Y106.713 E-.14125
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 28/50
; update layer progress
M73 L28
M991 S0 P27 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z5.8 I-1.186 J-.273 P1  F42000
G1 X142.554 Y135.941 Z5.8
G1 Z5.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13743
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z6 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z6
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z6 F4000
            G39.3 S1
            G0 Z6 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X136.421 Y138.502 F42000
G1 Z5.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13743
M204 S6000
G1 X137.954 Y137.954 E.05401
G1 X145.216 Y145.216 E.34069
G1 X147.345 Y144.684 E.0728
G1 X149.017 Y141.341 E.12398
G1 X142.95 Y135.274 E.2846
G1 X142.95 Y133.646 E.05401
M204 S10000
G1 X151.178 Y106.45 F42000
G1 F13743
M204 S6000
G1 X149.55 Y106.45 E.05401
G1 X142.95 Y113.05 E.30959
G1 X142.95 Y112.246 E.02664
G1 X152.05 Y121.346 E.42687
G1 X152.05 Y119.302 E.06779
G1 X142.95 Y128.402 E.42687
G1 X142.95 Y127.598 E.02664
G1 X151.576 Y136.224 E.40463
G1 X152.05 Y135.276 E.03516
G1 X152.05 Y134.654 E.02062
G1 X140.245 Y146.459 E.5538
G1 X139.076 Y146.752 E.03997
G1 X132.298 Y139.974 E.31795
G1 X130.867 Y140.485 E.05042
G1 X123.065 Y148.287 E.36598
G1 X125.99 Y149.018 E.10001
G1 X113.193 Y136.221 E.60034
G1 X113.05 Y136.17 E.00505
G1 X113.05 Y136.078 E.00306
G1 X103.95 Y126.978 E.42687
G1 X103.95 Y129.022 E.06779
G1 X113.05 Y119.922 E.42687
G1 X113.05 Y120.726 E.02664
G1 X103.95 Y111.626 E.42687
G1 X103.95 Y113.67 E.06779
G1 X111.17 Y106.45 E.33869
G1 X106.45 Y106.45 E.15656
G1 X113.05 Y113.05 E.30959
G1 X113.05 Y112.247 E.02664
G1 X103.95 Y121.346 E.42687
G1 X103.95 Y119.302 E.06779
G1 X113.05 Y128.402 E.42687
M73 P68 R6
G1 X113.05 Y127.598 E.02664
G1 X104.424 Y136.224 E.40463
G1 X103.95 Y135.276 E.03516
G1 X103.95 Y134.654 E.02062
G1 X115.755 Y146.459 E.5538
G1 X116.924 Y146.752 E.03997
G1 X123.702 Y139.974 E.31795
G1 X125.133 Y140.485 E.05042
G1 X132.935 Y148.287 E.36598
G1 X130.01 Y149.018 E.10001
G1 X142.807 Y136.221 E.60034
G1 X142.95 Y136.17 E.00505
G1 X142.95 Y136.078 E.00306
G1 X152.05 Y126.978 E.42687
G1 X152.05 Y129.022 E.06779
G1 X142.95 Y119.922 E.42687
G1 X142.95 Y120.726 E.02664
G1 X152.05 Y111.626 E.42687
G1 X152.05 Y113.67 E.06779
G1 X144.83 Y106.45 E.33869
G1 X143.202 Y106.45 E.05401
; WIPE_START
G1 F15476.087
G1 X144.83 Y106.45 E-.61876
G1 X145.093 Y106.713 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X139.25 Y111.624 Z6 F42000
G1 X113.05 Y133.646 Z6
G1 Z5.6
G1 E.8 F1800
G1 F13743
M204 S6000
G1 X113.05 Y135.274 E.05401
G1 X106.983 Y141.341 E.2846
G1 X108.655 Y144.684 E.12398
G1 X110.784 Y145.216 E.0728
G1 X118.046 Y137.954 E.34069
G1 X119.579 Y138.502 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 5.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X118.046 Y137.954 E-.61876
G1 X117.783 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 29/50
; update layer progress
M73 L29
M991 S0 P28 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z6 I.111 J1.212 P1  F42000
G1 X142.554 Y135.941 Z6
G1 Z5.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13882
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z6.2 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z6.2
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z6.2 F4000
            G39.3 S1
            G0 Z6.2 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.95 Y133.646 F42000
G1 Z5.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13882
M204 S6000
G1 X142.95 Y135.274 E.05401
G1 X149.017 Y141.341 E.2846
G1 X147.345 Y144.684 E.12398
G1 X145.216 Y145.216 E.0728
G1 X137.954 Y137.954 E.34069
G1 X136.421 Y138.502 E.05401
; WIPE_START
M73 P68 R5
G1 F15476.087
G1 X137.954 Y137.954 E-.61876
G1 X138.217 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.585 Y138.334 Z6.2 F42000
G1 X119.579 Y138.502 Z6.2
G1 Z5.8
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X118.046 Y137.954 E.05401
G1 X110.784 Y145.216 E.34069
G1 X108.655 Y144.684 E.0728
G1 X106.983 Y141.341 E.12398
G1 X113.05 Y135.274 E.2846
G1 X113.05 Y133.646 E.05401
; WIPE_START
G1 F15476.087
G1 X113.05 Y135.274 E-.61876
G1 X112.787 Y135.537 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.303 Y130.262 Z6.2 F42000
G1 X143.202 Y106.45 Z6.2
G1 Z5.8
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X144.83 Y106.45 E.05401
G1 X152.05 Y113.67 E.33869
G1 X152.05 Y111.626 E.06779
G1 X142.95 Y120.726 E.42687
G1 X142.95 Y119.922 E.02664
G1 X152.05 Y129.022 E.42687
G1 X152.05 Y126.978 E.06779
G1 X142.95 Y136.078 E.42687
G1 X142.95 Y136.17 E.00306
G1 X142.807 Y136.221 E.00505
G1 X130.01 Y149.018 E.60034
G1 X132.935 Y148.287 E.10001
G1 X125.133 Y140.485 E.36598
G1 X123.702 Y139.974 E.05042
G1 X116.924 Y146.752 E.31795
G1 X115.755 Y146.459 E.03997
G1 X103.95 Y134.654 E.5538
G1 X103.95 Y135.276 E.02062
G1 X104.424 Y136.224 E.03516
G1 X113.05 Y127.598 E.40463
G1 X113.05 Y128.402 E.02664
G1 X103.95 Y119.302 E.42687
G1 X103.95 Y121.346 E.06779
G1 X113.05 Y112.247 E.42687
G1 X113.05 Y113.05 E.02664
G1 X106.45 Y106.45 E.30959
G1 X111.17 Y106.45 E.15656
G1 X103.95 Y113.67 E.33869
G1 X103.95 Y111.626 E.06779
M73 P69 R5
G1 X113.05 Y120.726 E.42687
G1 X113.05 Y119.922 E.02664
G1 X103.95 Y129.022 E.42687
G1 X103.95 Y126.978 E.06779
G1 X113.05 Y136.078 E.42687
G1 X113.05 Y136.17 E.00306
G1 X113.193 Y136.221 E.00505
G1 X125.99 Y149.018 E.60034
G1 X123.065 Y148.287 E.10001
G1 X130.867 Y140.485 E.36598
G1 X132.298 Y139.974 E.05042
G1 X139.076 Y146.752 E.31795
G1 X140.245 Y146.459 E.03997
G1 X152.05 Y134.654 E.5538
G1 X152.05 Y135.276 E.02062
G1 X151.576 Y136.224 E.03516
G1 X142.95 Y127.598 E.40463
G1 X142.95 Y128.402 E.02664
G1 X152.05 Y119.302 E.42687
G1 X152.05 Y121.346 E.06779
G1 X142.95 Y112.246 E.42687
G1 X142.95 Y113.05 E.02664
G1 X149.55 Y106.45 E.30959
G1 X151.178 Y106.45 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X149.55 Y106.45 E-.61876
G1 X149.287 Y106.713 E-.14125
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 30/50
; update layer progress
M73 L30
M991 S0 P29 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z6.2 I-1.186 J-.273 P1  F42000
G1 X142.554 Y135.941 Z6.2
G1 Z6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13743
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z6.4 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z6.4
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z6.4 F4000
            G39.3 S1
            G0 Z6.4 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X136.421 Y138.502 F42000
G1 Z6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13743
M204 S6000
G1 X137.954 Y137.954 E.05401
G1 X145.216 Y145.216 E.34069
G1 X147.345 Y144.684 E.0728
G1 X149.017 Y141.341 E.12398
G1 X142.95 Y135.274 E.2846
G1 X142.95 Y133.646 E.05401
M204 S10000
G1 X151.178 Y106.45 F42000
G1 F13743
M204 S6000
G1 X149.55 Y106.45 E.05401
G1 X142.95 Y113.05 E.30959
G1 X142.95 Y112.246 E.02664
G1 X152.05 Y121.346 E.42687
G1 X152.05 Y119.302 E.06779
G1 X142.95 Y128.402 E.42687
G1 X142.95 Y127.598 E.02664
G1 X151.576 Y136.224 E.40463
G1 X152.05 Y135.276 E.03516
G1 X152.05 Y134.654 E.02062
G1 X140.245 Y146.459 E.5538
G1 X139.076 Y146.752 E.03997
G1 X132.298 Y139.974 E.31795
G1 X130.867 Y140.485 E.05042
G1 X123.065 Y148.287 E.36598
G1 X125.99 Y149.018 E.10001
G1 X113.193 Y136.221 E.60034
G1 X113.05 Y136.17 E.00505
G1 X113.05 Y136.078 E.00306
G1 X103.95 Y126.978 E.42687
G1 X103.95 Y129.022 E.06779
G1 X113.05 Y119.922 E.42687
G1 X113.05 Y120.726 E.02664
G1 X103.95 Y111.626 E.42687
G1 X103.95 Y113.67 E.06779
G1 X111.17 Y106.45 E.33869
G1 X106.45 Y106.45 E.15656
G1 X113.05 Y113.05 E.30959
G1 X113.05 Y112.247 E.02664
G1 X103.95 Y121.346 E.42687
G1 X103.95 Y119.302 E.06779
G1 X113.05 Y128.402 E.42687
G1 X113.05 Y127.598 E.02664
G1 X104.424 Y136.224 E.40463
G1 X103.95 Y135.276 E.03516
G1 X103.95 Y134.654 E.02062
G1 X115.755 Y146.459 E.5538
G1 X116.924 Y146.752 E.03997
G1 X123.702 Y139.974 E.31795
G1 X125.133 Y140.485 E.05042
G1 X132.935 Y148.287 E.36598
G1 X130.01 Y149.018 E.10001
G1 X142.807 Y136.221 E.60034
G1 X142.95 Y136.17 E.00505
G1 X142.95 Y136.078 E.00306
G1 X152.05 Y126.978 E.42687
G1 X152.05 Y129.022 E.06779
G1 X142.95 Y119.922 E.42687
G1 X142.95 Y120.726 E.02664
G1 X152.05 Y111.626 E.42687
G1 X152.05 Y113.67 E.06779
G1 X144.83 Y106.45 E.33869
G1 X143.202 Y106.45 E.05401
; WIPE_START
G1 F15476.087
G1 X144.83 Y106.45 E-.61876
G1 X145.093 Y106.713 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X139.25 Y111.624 Z6.4 F42000
G1 X113.05 Y133.646 Z6.4
G1 Z6
G1 E.8 F1800
G1 F13743
M204 S6000
G1 X113.05 Y135.274 E.05401
G1 X106.983 Y141.341 E.2846
G1 X108.655 Y144.684 E.12398
G1 X110.784 Y145.216 E.0728
G1 X118.046 Y137.954 E.34069
M73 P70 R5
G1 X119.579 Y138.502 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 6.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X118.046 Y137.954 E-.61876
G1 X117.783 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 31/50
; update layer progress
M73 L31
M991 S0 P30 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z6.4 I.111 J1.212 P1  F42000
G1 X142.554 Y135.941 Z6.4
G1 Z6.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13882
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z6.6 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z6.6
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z6.6 F4000
            G39.3 S1
            G0 Z6.6 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.95 Y133.646 F42000
G1 Z6.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13882
M204 S6000
G1 X142.95 Y135.274 E.05401
G1 X149.017 Y141.341 E.2846
G1 X147.345 Y144.684 E.12398
G1 X145.216 Y145.216 E.0728
G1 X137.954 Y137.954 E.34069
G1 X136.421 Y138.502 E.05401
; WIPE_START
G1 F15476.087
G1 X137.954 Y137.954 E-.61876
G1 X138.217 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.585 Y138.334 Z6.6 F42000
G1 X119.579 Y138.502 Z6.6
G1 Z6.2
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X118.046 Y137.954 E.05401
G1 X110.784 Y145.216 E.34069
G1 X108.655 Y144.684 E.0728
G1 X106.983 Y141.341 E.12398
G1 X113.05 Y135.274 E.2846
G1 X113.05 Y133.646 E.05401
; WIPE_START
G1 F15476.087
G1 X113.05 Y135.274 E-.61876
G1 X112.787 Y135.537 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.303 Y130.262 Z6.6 F42000
G1 X143.202 Y106.45 Z6.6
G1 Z6.2
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X144.83 Y106.45 E.05401
G1 X152.05 Y113.67 E.33869
G1 X152.05 Y111.626 E.06779
G1 X142.95 Y120.726 E.42687
G1 X142.95 Y119.922 E.02664
G1 X152.05 Y129.022 E.42687
G1 X152.05 Y126.978 E.06779
G1 X142.95 Y136.078 E.42687
G1 X142.95 Y136.17 E.00306
G1 X142.807 Y136.221 E.00505
G1 X130.01 Y149.018 E.60034
G1 X132.935 Y148.287 E.10001
G1 X125.133 Y140.485 E.36598
G1 X123.702 Y139.974 E.05042
G1 X116.924 Y146.752 E.31795
G1 X115.755 Y146.459 E.03997
G1 X103.95 Y134.654 E.5538
G1 X103.95 Y135.276 E.02062
G1 X104.424 Y136.224 E.03516
G1 X113.05 Y127.598 E.40463
G1 X113.05 Y128.402 E.02664
G1 X103.95 Y119.302 E.42687
G1 X103.95 Y121.346 E.06779
G1 X113.05 Y112.247 E.42687
G1 X113.05 Y113.05 E.02664
G1 X106.45 Y106.45 E.30959
G1 X111.17 Y106.45 E.15656
G1 X103.95 Y113.67 E.33869
G1 X103.95 Y111.626 E.06779
G1 X113.05 Y120.726 E.42687
G1 X113.05 Y119.922 E.02664
G1 X103.95 Y129.022 E.42687
G1 X103.95 Y126.978 E.06779
G1 X113.05 Y136.078 E.42687
G1 X113.05 Y136.17 E.00306
G1 X113.193 Y136.221 E.00505
G1 X125.99 Y149.018 E.60034
G1 X123.065 Y148.287 E.10001
G1 X130.867 Y140.485 E.36598
G1 X132.298 Y139.974 E.05042
G1 X139.076 Y146.752 E.31795
G1 X140.245 Y146.459 E.03997
G1 X152.05 Y134.654 E.5538
G1 X152.05 Y135.276 E.02062
G1 X151.576 Y136.224 E.03516
G1 X142.95 Y127.598 E.40463
G1 X142.95 Y128.402 E.02664
G1 X152.05 Y119.302 E.42687
G1 X152.05 Y121.346 E.06779
G1 X142.95 Y112.246 E.42687
G1 X142.95 Y113.05 E.02664
G1 X149.55 Y106.45 E.30959
G1 X151.178 Y106.45 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 6.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X149.55 Y106.45 E-.61876
G1 X149.287 Y106.713 E-.14125
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 32/50
; update layer progress
M73 L32
M991 S0 P31 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
M73 P71 R5
G3 Z6.6 I-1.186 J-.273 P1  F42000
G1 X142.554 Y135.941 Z6.6
G1 Z6.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13743
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z6.8 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z6.8
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z6.8 F4000
            G39.3 S1
            G0 Z6.8 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X136.421 Y138.502 F42000
G1 Z6.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13743
M204 S6000
G1 X137.954 Y137.954 E.05401
G1 X145.216 Y145.216 E.34069
G1 X147.345 Y144.684 E.0728
G1 X149.017 Y141.341 E.12398
G1 X142.95 Y135.274 E.2846
G1 X142.95 Y133.646 E.05401
M204 S10000
G1 X151.178 Y106.45 F42000
G1 F13743
M204 S6000
G1 X149.55 Y106.45 E.05401
G1 X142.95 Y113.05 E.30959
G1 X142.95 Y112.246 E.02664
G1 X152.05 Y121.346 E.42687
G1 X152.05 Y119.302 E.06779
G1 X142.95 Y128.402 E.42687
G1 X142.95 Y127.598 E.02664
G1 X151.576 Y136.224 E.40463
G1 X152.05 Y135.276 E.03516
G1 X152.05 Y134.654 E.02062
G1 X140.245 Y146.459 E.5538
G1 X139.076 Y146.752 E.03997
G1 X132.298 Y139.974 E.31795
G1 X130.867 Y140.485 E.05042
G1 X123.065 Y148.287 E.36598
G1 X125.99 Y149.018 E.10001
G1 X113.193 Y136.221 E.60034
G1 X113.05 Y136.17 E.00505
G1 X113.05 Y136.078 E.00306
G1 X103.95 Y126.978 E.42687
G1 X103.95 Y129.022 E.06779
G1 X113.05 Y119.922 E.42687
G1 X113.05 Y120.726 E.02664
G1 X103.95 Y111.626 E.42687
G1 X103.95 Y113.67 E.06779
G1 X111.17 Y106.45 E.33869
G1 X106.45 Y106.45 E.15656
G1 X113.05 Y113.05 E.30959
G1 X113.05 Y112.247 E.02664
G1 X103.95 Y121.346 E.42687
G1 X103.95 Y119.302 E.06779
G1 X113.05 Y128.402 E.42687
G1 X113.05 Y127.598 E.02664
G1 X104.424 Y136.224 E.40463
G1 X103.95 Y135.276 E.03516
G1 X103.95 Y134.654 E.02062
G1 X115.755 Y146.459 E.5538
G1 X116.924 Y146.752 E.03997
G1 X123.702 Y139.974 E.31795
G1 X125.133 Y140.485 E.05042
G1 X132.935 Y148.287 E.36598
G1 X130.01 Y149.018 E.10001
G1 X142.807 Y136.221 E.60034
G1 X142.95 Y136.17 E.00505
G1 X142.95 Y136.078 E.00306
G1 X152.05 Y126.978 E.42687
G1 X152.05 Y129.022 E.06779
G1 X142.95 Y119.922 E.42687
G1 X142.95 Y120.726 E.02664
G1 X152.05 Y111.626 E.42687
G1 X152.05 Y113.67 E.06779
G1 X144.83 Y106.45 E.33869
G1 X143.202 Y106.45 E.05401
; WIPE_START
G1 F15476.087
G1 X144.83 Y106.45 E-.61876
G1 X145.093 Y106.713 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X139.25 Y111.624 Z6.8 F42000
G1 X113.05 Y133.646 Z6.8
G1 Z6.4
G1 E.8 F1800
G1 F13743
M204 S6000
G1 X113.05 Y135.274 E.05401
G1 X106.983 Y141.341 E.2846
G1 X108.655 Y144.684 E.12398
G1 X110.784 Y145.216 E.0728
G1 X118.046 Y137.954 E.34069
G1 X119.579 Y138.502 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 6.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X118.046 Y137.954 E-.61876
G1 X117.783 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 33/50
; update layer progress
M73 L33
M991 S0 P32 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z6.8 I.111 J1.212 P1  F42000
G1 X142.554 Y135.941 Z6.8
G1 Z6.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13882
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z7 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z7
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z7 F4000
            G39.3 S1
            G0 Z7 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.95 Y133.646 F42000
G1 Z6.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
M73 P72 R5
G1 F13882
M204 S6000
G1 X142.95 Y135.274 E.05401
G1 X149.017 Y141.341 E.2846
G1 X147.345 Y144.684 E.12398
G1 X145.216 Y145.216 E.0728
G1 X137.954 Y137.954 E.34069
G1 X136.421 Y138.502 E.05401
; WIPE_START
G1 F15476.087
G1 X137.954 Y137.954 E-.61876
G1 X138.217 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.585 Y138.334 Z7 F42000
G1 X119.579 Y138.502 Z7
G1 Z6.6
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X118.046 Y137.954 E.05401
G1 X110.784 Y145.216 E.34069
G1 X108.655 Y144.684 E.0728
G1 X106.983 Y141.341 E.12398
G1 X113.05 Y135.274 E.2846
G1 X113.05 Y133.646 E.05401
; WIPE_START
G1 F15476.087
G1 X113.05 Y135.274 E-.61876
G1 X112.787 Y135.537 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.303 Y130.262 Z7 F42000
G1 X143.202 Y106.45 Z7
G1 Z6.6
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X144.83 Y106.45 E.05401
G1 X152.05 Y113.67 E.33869
G1 X152.05 Y111.626 E.06779
G1 X142.95 Y120.726 E.42687
G1 X142.95 Y119.922 E.02664
G1 X152.05 Y129.022 E.42687
G1 X152.05 Y126.978 E.06779
G1 X142.95 Y136.078 E.42687
G1 X142.95 Y136.17 E.00306
G1 X142.807 Y136.221 E.00505
G1 X130.01 Y149.018 E.60034
G1 X132.935 Y148.287 E.10001
G1 X125.133 Y140.485 E.36598
G1 X123.702 Y139.974 E.05042
G1 X116.924 Y146.752 E.31795
G1 X115.755 Y146.459 E.03997
G1 X103.95 Y134.654 E.5538
G1 X103.95 Y135.276 E.02062
G1 X104.424 Y136.224 E.03516
G1 X113.05 Y127.598 E.40463
G1 X113.05 Y128.402 E.02664
G1 X103.95 Y119.302 E.42687
G1 X103.95 Y121.346 E.06779
G1 X113.05 Y112.247 E.42687
G1 X113.05 Y113.05 E.02664
G1 X106.45 Y106.45 E.30959
G1 X111.17 Y106.45 E.15656
G1 X103.95 Y113.67 E.33869
G1 X103.95 Y111.626 E.06779
G1 X113.05 Y120.726 E.42687
G1 X113.05 Y119.922 E.02664
G1 X103.95 Y129.022 E.42687
G1 X103.95 Y126.978 E.06779
G1 X113.05 Y136.078 E.42687
G1 X113.05 Y136.17 E.00306
G1 X113.193 Y136.221 E.00505
G1 X125.99 Y149.018 E.60034
G1 X123.065 Y148.287 E.10001
G1 X130.867 Y140.485 E.36598
G1 X132.298 Y139.974 E.05042
G1 X139.076 Y146.752 E.31795
G1 X140.245 Y146.459 E.03997
G1 X152.05 Y134.654 E.5538
G1 X152.05 Y135.276 E.02062
G1 X151.576 Y136.224 E.03516
G1 X142.95 Y127.598 E.40463
G1 X142.95 Y128.402 E.02664
G1 X152.05 Y119.302 E.42687
G1 X152.05 Y121.346 E.06779
G1 X142.95 Y112.246 E.42687
G1 X142.95 Y113.05 E.02664
G1 X149.55 Y106.45 E.30959
G1 X151.178 Y106.45 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 6.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X149.55 Y106.45 E-.61876
G1 X149.287 Y106.713 E-.14125
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 34/50
; update layer progress
M73 L34
M991 S0 P33 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z7 I-1.186 J-.273 P1  F42000
G1 X142.554 Y135.941 Z7
G1 Z6.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13743
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z7.2 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z7.2
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z7.2 F4000
            G39.3 S1
            G0 Z7.2 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X136.421 Y138.502 F42000
G1 Z6.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13743
M204 S6000
G1 X137.954 Y137.954 E.05401
G1 X145.216 Y145.216 E.34069
G1 X147.345 Y144.684 E.0728
G1 X149.017 Y141.341 E.12398
G1 X142.95 Y135.274 E.2846
G1 X142.95 Y133.646 E.05401
M204 S10000
G1 X151.178 Y106.45 F42000
G1 F13743
M204 S6000
G1 X149.55 Y106.45 E.05401
G1 X142.95 Y113.05 E.30959
G1 X142.95 Y112.246 E.02664
G1 X152.05 Y121.346 E.42687
G1 X152.05 Y119.302 E.06779
G1 X142.95 Y128.402 E.42687
G1 X142.95 Y127.598 E.02664
G1 X151.576 Y136.224 E.40463
G1 X152.05 Y135.276 E.03516
G1 X152.05 Y134.654 E.02062
G1 X140.245 Y146.459 E.5538
G1 X139.076 Y146.752 E.03997
G1 X132.298 Y139.974 E.31795
G1 X130.867 Y140.485 E.05042
G1 X123.065 Y148.287 E.36598
G1 X125.99 Y149.018 E.10001
G1 X113.193 Y136.221 E.60034
G1 X113.05 Y136.17 E.00505
G1 X113.05 Y136.078 E.00306
G1 X103.95 Y126.978 E.42687
G1 X103.95 Y129.022 E.06779
G1 X113.05 Y119.922 E.42687
G1 X113.05 Y120.726 E.02664
G1 X103.95 Y111.626 E.42687
G1 X103.95 Y113.67 E.06779
G1 X111.17 Y106.45 E.33869
G1 X106.45 Y106.45 E.15656
G1 X113.05 Y113.05 E.30959
G1 X113.05 Y112.247 E.02664
G1 X103.95 Y121.346 E.42687
M73 P73 R5
G1 X103.95 Y119.302 E.06779
G1 X113.05 Y128.402 E.42687
G1 X113.05 Y127.598 E.02664
G1 X104.424 Y136.224 E.40463
G1 X103.95 Y135.276 E.03516
G1 X103.95 Y134.654 E.02062
G1 X115.755 Y146.459 E.5538
G1 X116.924 Y146.752 E.03997
G1 X123.702 Y139.974 E.31795
G1 X125.133 Y140.485 E.05042
G1 X132.935 Y148.287 E.36598
G1 X130.01 Y149.018 E.10001
G1 X142.807 Y136.221 E.60034
G1 X142.95 Y136.17 E.00505
G1 X142.95 Y136.078 E.00306
G1 X152.05 Y126.978 E.42687
G1 X152.05 Y129.022 E.06779
G1 X142.95 Y119.922 E.42687
G1 X142.95 Y120.726 E.02664
G1 X152.05 Y111.626 E.42687
G1 X152.05 Y113.67 E.06779
G1 X144.83 Y106.45 E.33869
G1 X143.202 Y106.45 E.05401
; WIPE_START
G1 F15476.087
G1 X144.83 Y106.45 E-.61876
G1 X145.093 Y106.713 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X139.25 Y111.624 Z7.2 F42000
G1 X113.05 Y133.646 Z7.2
G1 Z6.8
G1 E.8 F1800
G1 F13743
M204 S6000
G1 X113.05 Y135.274 E.05401
G1 X106.983 Y141.341 E.2846
G1 X108.655 Y144.684 E.12398
G1 X110.784 Y145.216 E.0728
G1 X118.046 Y137.954 E.34069
G1 X119.579 Y138.502 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 7
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X118.046 Y137.954 E-.61876
G1 X117.783 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 35/50
; update layer progress
M73 L35
M991 S0 P34 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z7.2 I.111 J1.212 P1  F42000
G1 X142.554 Y135.941 Z7.2
G1 Z7
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13882
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z7.4 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z7.4
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z7.4 F4000
            G39.3 S1
            G0 Z7.4 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.95 Y133.646 F42000
G1 Z7
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13882
M204 S6000
G1 X142.95 Y135.274 E.05401
G1 X149.017 Y141.341 E.2846
G1 X147.345 Y144.684 E.12398
G1 X145.216 Y145.216 E.0728
G1 X137.954 Y137.954 E.34069
G1 X136.421 Y138.502 E.05401
; WIPE_START
G1 F15476.087
G1 X137.954 Y137.954 E-.61876
G1 X138.217 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.585 Y138.334 Z7.4 F42000
G1 X119.579 Y138.502 Z7.4
G1 Z7
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X118.046 Y137.954 E.05401
G1 X110.784 Y145.216 E.34069
G1 X108.655 Y144.684 E.0728
G1 X106.983 Y141.341 E.12398
G1 X113.05 Y135.274 E.2846
G1 X113.05 Y133.646 E.05401
; WIPE_START
G1 F15476.087
G1 X113.05 Y135.274 E-.61876
G1 X112.787 Y135.537 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.303 Y130.262 Z7.4 F42000
G1 X143.202 Y106.45 Z7.4
G1 Z7
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X144.83 Y106.45 E.05401
G1 X152.05 Y113.67 E.33869
G1 X152.05 Y111.626 E.06779
G1 X142.95 Y120.726 E.42687
G1 X142.95 Y119.922 E.02664
G1 X152.05 Y129.022 E.42687
G1 X152.05 Y126.978 E.06779
G1 X142.95 Y136.078 E.42687
G1 X142.95 Y136.17 E.00306
G1 X142.807 Y136.221 E.00505
G1 X130.01 Y149.018 E.60034
G1 X132.935 Y148.287 E.10001
G1 X125.133 Y140.485 E.36598
G1 X123.702 Y139.974 E.05042
G1 X116.924 Y146.752 E.31795
G1 X115.755 Y146.459 E.03997
G1 X103.95 Y134.654 E.5538
G1 X103.95 Y135.276 E.02062
G1 X104.424 Y136.224 E.03516
G1 X113.05 Y127.598 E.40463
G1 X113.05 Y128.402 E.02664
G1 X103.95 Y119.302 E.42687
G1 X103.95 Y121.346 E.06779
G1 X113.05 Y112.247 E.42687
G1 X113.05 Y113.05 E.02664
G1 X106.45 Y106.45 E.30959
G1 X111.17 Y106.45 E.15656
G1 X103.95 Y113.67 E.33869
G1 X103.95 Y111.626 E.06779
M73 P73 R4
G1 X113.05 Y120.726 E.42687
G1 X113.05 Y119.922 E.02664
G1 X103.95 Y129.022 E.42687
G1 X103.95 Y126.978 E.06779
G1 X113.05 Y136.078 E.42687
G1 X113.05 Y136.17 E.00306
G1 X113.193 Y136.221 E.00505
G1 X125.99 Y149.018 E.60034
G1 X123.065 Y148.287 E.10001
M73 P74 R4
G1 X130.867 Y140.485 E.36598
G1 X132.298 Y139.974 E.05042
G1 X139.076 Y146.752 E.31795
G1 X140.245 Y146.459 E.03997
G1 X152.05 Y134.654 E.5538
G1 X152.05 Y135.276 E.02062
G1 X151.576 Y136.224 E.03516
G1 X142.95 Y127.598 E.40463
G1 X142.95 Y128.402 E.02664
G1 X152.05 Y119.302 E.42687
G1 X152.05 Y121.346 E.06779
G1 X142.95 Y112.246 E.42687
G1 X142.95 Y113.05 E.02664
G1 X149.55 Y106.45 E.30959
G1 X151.178 Y106.45 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 7.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X149.55 Y106.45 E-.61876
G1 X149.287 Y106.713 E-.14125
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 36/50
; update layer progress
M73 L36
M991 S0 P35 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z7.4 I-1.186 J-.273 P1  F42000
G1 X142.554 Y135.941 Z7.4
G1 Z7.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13743
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z7.6 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z7.6
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z7.6 F4000
            G39.3 S1
            G0 Z7.6 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X136.421 Y138.502 F42000
G1 Z7.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13743
M204 S6000
G1 X137.954 Y137.954 E.05401
G1 X145.216 Y145.216 E.34069
G1 X147.345 Y144.684 E.0728
G1 X149.017 Y141.341 E.12398
G1 X142.95 Y135.274 E.2846
G1 X142.95 Y133.646 E.05401
M204 S10000
G1 X151.178 Y106.45 F42000
G1 F13743
M204 S6000
G1 X149.55 Y106.45 E.05401
G1 X142.95 Y113.05 E.30959
G1 X142.95 Y112.246 E.02664
G1 X152.05 Y121.346 E.42687
G1 X152.05 Y119.302 E.06779
G1 X142.95 Y128.402 E.42687
G1 X142.95 Y127.598 E.02664
G1 X151.576 Y136.224 E.40463
G1 X152.05 Y135.276 E.03516
G1 X152.05 Y134.654 E.02062
G1 X140.245 Y146.459 E.5538
G1 X139.076 Y146.752 E.03997
G1 X132.298 Y139.974 E.31795
G1 X130.867 Y140.485 E.05042
G1 X123.065 Y148.287 E.36598
G1 X125.99 Y149.018 E.10001
G1 X113.193 Y136.221 E.60034
G1 X113.05 Y136.17 E.00505
G1 X113.05 Y136.078 E.00306
G1 X103.95 Y126.978 E.42687
G1 X103.95 Y129.022 E.06779
G1 X113.05 Y119.922 E.42687
G1 X113.05 Y120.726 E.02664
G1 X103.95 Y111.626 E.42687
G1 X103.95 Y113.67 E.06779
G1 X111.17 Y106.45 E.33869
G1 X106.45 Y106.45 E.15656
G1 X113.05 Y113.05 E.30959
G1 X113.05 Y112.247 E.02664
G1 X103.95 Y121.346 E.42687
G1 X103.95 Y119.302 E.06779
G1 X113.05 Y128.402 E.42687
G1 X113.05 Y127.598 E.02664
G1 X104.424 Y136.224 E.40463
G1 X103.95 Y135.276 E.03516
G1 X103.95 Y134.654 E.02062
G1 X115.755 Y146.459 E.5538
G1 X116.924 Y146.752 E.03997
G1 X123.702 Y139.974 E.31795
G1 X125.133 Y140.485 E.05042
G1 X132.935 Y148.287 E.36598
G1 X130.01 Y149.018 E.10001
G1 X142.807 Y136.221 E.60034
G1 X142.95 Y136.17 E.00505
G1 X142.95 Y136.078 E.00306
G1 X152.05 Y126.978 E.42687
G1 X152.05 Y129.022 E.06779
G1 X142.95 Y119.922 E.42687
G1 X142.95 Y120.726 E.02664
G1 X152.05 Y111.626 E.42687
G1 X152.05 Y113.67 E.06779
G1 X144.83 Y106.45 E.33869
G1 X143.202 Y106.45 E.05401
; WIPE_START
G1 F15476.087
G1 X144.83 Y106.45 E-.61876
G1 X145.093 Y106.713 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X139.25 Y111.624 Z7.6 F42000
G1 X113.05 Y133.646 Z7.6
G1 Z7.2
G1 E.8 F1800
G1 F13743
M204 S6000
G1 X113.05 Y135.274 E.05401
G1 X106.983 Y141.341 E.2846
G1 X108.655 Y144.684 E.12398
G1 X110.784 Y145.216 E.0728
G1 X118.046 Y137.954 E.34069
G1 X119.579 Y138.502 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 7.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X118.046 Y137.954 E-.61876
G1 X117.783 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 37/50
; update layer progress
M73 L37
M991 S0 P36 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z7.6 I.111 J1.212 P1  F42000
G1 X142.554 Y135.941 Z7.6
G1 Z7.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13882
M204 S6000
G1 X142.602 Y135.924 E.0017
M73 P75 R4
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z7.8 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z7.8
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z7.8 F4000
            G39.3 S1
            G0 Z7.8 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.95 Y133.646 F42000
G1 Z7.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13882
M204 S6000
G1 X142.95 Y135.274 E.05401
G1 X149.017 Y141.341 E.2846
G1 X147.345 Y144.684 E.12398
G1 X145.216 Y145.216 E.0728
G1 X137.954 Y137.954 E.34069
G1 X136.421 Y138.502 E.05401
; WIPE_START
G1 F15476.087
G1 X137.954 Y137.954 E-.61876
G1 X138.217 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.585 Y138.334 Z7.8 F42000
G1 X119.579 Y138.502 Z7.8
G1 Z7.4
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X118.046 Y137.954 E.05401
G1 X110.784 Y145.216 E.34069
G1 X108.655 Y144.684 E.0728
G1 X106.983 Y141.341 E.12398
G1 X113.05 Y135.274 E.2846
G1 X113.05 Y133.646 E.05401
; WIPE_START
G1 F15476.087
G1 X113.05 Y135.274 E-.61876
G1 X112.787 Y135.537 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.303 Y130.262 Z7.8 F42000
G1 X143.202 Y106.45 Z7.8
G1 Z7.4
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X144.83 Y106.45 E.05401
G1 X152.05 Y113.67 E.33869
G1 X152.05 Y111.626 E.06779
G1 X142.95 Y120.726 E.42687
G1 X142.95 Y119.922 E.02664
G1 X152.05 Y129.022 E.42687
G1 X152.05 Y126.978 E.06779
G1 X142.95 Y136.078 E.42687
G1 X142.95 Y136.17 E.00306
G1 X142.807 Y136.221 E.00505
G1 X130.01 Y149.018 E.60034
G1 X132.935 Y148.287 E.10001
G1 X125.133 Y140.485 E.36598
G1 X123.702 Y139.974 E.05042
G1 X116.924 Y146.752 E.31795
G1 X115.755 Y146.459 E.03997
G1 X103.95 Y134.654 E.5538
G1 X103.95 Y135.276 E.02062
G1 X104.424 Y136.224 E.03516
G1 X113.05 Y127.598 E.40463
G1 X113.05 Y128.402 E.02664
G1 X103.95 Y119.302 E.42687
G1 X103.95 Y121.346 E.06779
G1 X113.05 Y112.247 E.42687
G1 X113.05 Y113.05 E.02664
G1 X106.45 Y106.45 E.30959
G1 X111.17 Y106.45 E.15656
G1 X103.95 Y113.67 E.33869
G1 X103.95 Y111.626 E.06779
G1 X113.05 Y120.726 E.42687
G1 X113.05 Y119.922 E.02664
G1 X103.95 Y129.022 E.42687
G1 X103.95 Y126.978 E.06779
G1 X113.05 Y136.078 E.42687
G1 X113.05 Y136.17 E.00306
G1 X113.193 Y136.221 E.00505
G1 X125.99 Y149.018 E.60034
G1 X123.065 Y148.287 E.10001
G1 X130.867 Y140.485 E.36598
G1 X132.298 Y139.974 E.05042
G1 X139.076 Y146.752 E.31795
G1 X140.245 Y146.459 E.03997
G1 X152.05 Y134.654 E.5538
G1 X152.05 Y135.276 E.02062
G1 X151.576 Y136.224 E.03516
G1 X142.95 Y127.598 E.40463
G1 X142.95 Y128.402 E.02664
G1 X152.05 Y119.302 E.42687
G1 X152.05 Y121.346 E.06779
G1 X142.95 Y112.246 E.42687
G1 X142.95 Y113.05 E.02664
G1 X149.55 Y106.45 E.30959
G1 X151.178 Y106.45 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 7.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X149.55 Y106.45 E-.61876
G1 X149.287 Y106.713 E-.14125
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 38/50
; update layer progress
M73 L38
M991 S0 P37 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z7.8 I-1.186 J-.273 P1  F42000
G1 X142.554 Y135.941 Z7.8
G1 Z7.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13743
M204 S6000
G1 X142.602 Y135.924 E.0017
M73 P76 R4
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z8 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z8
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z8 F4000
            G39.3 S1
            G0 Z8 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X136.421 Y138.502 F42000
G1 Z7.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13743
M204 S6000
G1 X137.954 Y137.954 E.05401
G1 X145.216 Y145.216 E.34069
G1 X147.345 Y144.684 E.0728
G1 X149.017 Y141.341 E.12398
G1 X142.95 Y135.274 E.2846
G1 X142.95 Y133.646 E.05401
M204 S10000
G1 X151.178 Y106.45 F42000
G1 F13743
M204 S6000
G1 X149.55 Y106.45 E.05401
G1 X142.95 Y113.05 E.30959
G1 X142.95 Y112.246 E.02664
G1 X152.05 Y121.346 E.42687
G1 X152.05 Y119.302 E.06779
G1 X142.95 Y128.402 E.42687
G1 X142.95 Y127.598 E.02664
G1 X151.576 Y136.224 E.40463
G1 X152.05 Y135.276 E.03516
G1 X152.05 Y134.654 E.02062
G1 X140.245 Y146.459 E.5538
G1 X139.076 Y146.752 E.03997
G1 X132.298 Y139.974 E.31795
G1 X130.867 Y140.485 E.05042
G1 X123.065 Y148.287 E.36598
G1 X125.99 Y149.018 E.10001
G1 X113.193 Y136.221 E.60034
G1 X113.05 Y136.17 E.00505
G1 X113.05 Y136.078 E.00306
G1 X103.95 Y126.978 E.42687
G1 X103.95 Y129.022 E.06779
G1 X113.05 Y119.922 E.42687
G1 X113.05 Y120.726 E.02664
G1 X103.95 Y111.626 E.42687
G1 X103.95 Y113.67 E.06779
G1 X111.17 Y106.45 E.33869
G1 X106.45 Y106.45 E.15656
G1 X113.05 Y113.05 E.30959
G1 X113.05 Y112.247 E.02664
G1 X103.95 Y121.346 E.42687
G1 X103.95 Y119.302 E.06779
G1 X113.05 Y128.402 E.42687
G1 X113.05 Y127.598 E.02664
G1 X104.424 Y136.224 E.40463
G1 X103.95 Y135.276 E.03516
G1 X103.95 Y134.654 E.02062
G1 X115.755 Y146.459 E.5538
G1 X116.924 Y146.752 E.03997
G1 X123.702 Y139.974 E.31795
G1 X125.133 Y140.485 E.05042
G1 X132.935 Y148.287 E.36598
G1 X130.01 Y149.018 E.10001
G1 X142.807 Y136.221 E.60034
G1 X142.95 Y136.17 E.00505
G1 X142.95 Y136.078 E.00306
G1 X152.05 Y126.978 E.42687
G1 X152.05 Y129.022 E.06779
G1 X142.95 Y119.922 E.42687
G1 X142.95 Y120.726 E.02664
G1 X152.05 Y111.626 E.42687
G1 X152.05 Y113.67 E.06779
G1 X144.83 Y106.45 E.33869
G1 X143.202 Y106.45 E.05401
; WIPE_START
G1 F15476.087
G1 X144.83 Y106.45 E-.61876
G1 X145.093 Y106.713 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X139.25 Y111.624 Z8 F42000
G1 X113.05 Y133.646 Z8
G1 Z7.6
G1 E.8 F1800
G1 F13743
M204 S6000
G1 X113.05 Y135.274 E.05401
G1 X106.983 Y141.341 E.2846
G1 X108.655 Y144.684 E.12398
G1 X110.784 Y145.216 E.0728
G1 X118.046 Y137.954 E.34069
G1 X119.579 Y138.502 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 7.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X118.046 Y137.954 E-.61876
G1 X117.783 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 39/50
; update layer progress
M73 L39
M991 S0 P38 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z8 I.111 J1.212 P1  F42000
G1 X142.554 Y135.941 Z8
G1 Z7.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13882
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z8.2 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z8.2
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z8.2 F4000
            G39.3 S1
            G0 Z8.2 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.95 Y133.646 F42000
G1 Z7.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13882
M204 S6000
G1 X142.95 Y135.274 E.05401
G1 X149.017 Y141.341 E.2846
G1 X147.345 Y144.684 E.12398
M73 P77 R4
G1 X145.216 Y145.216 E.0728
G1 X137.954 Y137.954 E.34069
G1 X136.421 Y138.502 E.05401
; WIPE_START
G1 F15476.087
G1 X137.954 Y137.954 E-.61876
G1 X138.217 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.585 Y138.334 Z8.2 F42000
G1 X119.579 Y138.502 Z8.2
G1 Z7.8
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X118.046 Y137.954 E.05401
G1 X110.784 Y145.216 E.34069
G1 X108.655 Y144.684 E.0728
G1 X106.983 Y141.341 E.12398
G1 X113.05 Y135.274 E.2846
G1 X113.05 Y133.646 E.05401
; WIPE_START
G1 F15476.087
G1 X113.05 Y135.274 E-.61876
G1 X112.787 Y135.537 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.303 Y130.262 Z8.2 F42000
G1 X143.202 Y106.45 Z8.2
G1 Z7.8
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X144.83 Y106.45 E.05401
G1 X152.05 Y113.67 E.33869
G1 X152.05 Y111.626 E.06779
G1 X142.95 Y120.726 E.42687
G1 X142.95 Y119.922 E.02664
G1 X152.05 Y129.022 E.42687
G1 X152.05 Y126.978 E.06779
G1 X142.95 Y136.078 E.42687
G1 X142.95 Y136.17 E.00306
G1 X142.807 Y136.221 E.00505
G1 X130.01 Y149.018 E.60034
G1 X132.935 Y148.287 E.10001
G1 X125.133 Y140.485 E.36598
G1 X123.702 Y139.974 E.05042
G1 X116.924 Y146.752 E.31795
G1 X115.755 Y146.459 E.03997
G1 X103.95 Y134.654 E.5538
G1 X103.95 Y135.276 E.02062
G1 X104.424 Y136.224 E.03516
G1 X113.05 Y127.598 E.40463
G1 X113.05 Y128.402 E.02664
G1 X103.95 Y119.302 E.42687
G1 X103.95 Y121.346 E.06779
G1 X113.05 Y112.247 E.42687
G1 X113.05 Y113.05 E.02664
G1 X106.45 Y106.45 E.30959
G1 X111.17 Y106.45 E.15656
G1 X103.95 Y113.67 E.33869
G1 X103.95 Y111.626 E.06779
G1 X113.05 Y120.726 E.42687
G1 X113.05 Y119.922 E.02664
G1 X103.95 Y129.022 E.42687
G1 X103.95 Y126.978 E.06779
G1 X113.05 Y136.078 E.42687
G1 X113.05 Y136.17 E.00306
G1 X113.193 Y136.221 E.00505
G1 X125.99 Y149.018 E.60034
G1 X123.065 Y148.287 E.10001
G1 X130.867 Y140.485 E.36598
G1 X132.298 Y139.974 E.05042
G1 X139.076 Y146.752 E.31795
G1 X140.245 Y146.459 E.03997
G1 X152.05 Y134.654 E.5538
G1 X152.05 Y135.276 E.02062
G1 X151.576 Y136.224 E.03516
G1 X142.95 Y127.598 E.40463
G1 X142.95 Y128.402 E.02664
G1 X152.05 Y119.302 E.42687
G1 X152.05 Y121.346 E.06779
G1 X142.95 Y112.246 E.42687
G1 X142.95 Y113.05 E.02664
G1 X149.55 Y106.45 E.30959
G1 X151.178 Y106.45 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X149.55 Y106.45 E-.61876
G1 X149.287 Y106.713 E-.14125
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 40/50
; update layer progress
M73 L40
M991 S0 P39 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z8.2 I-1.186 J-.273 P1  F42000
G1 X142.554 Y135.941 Z8.2
G1 Z8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13743
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z8.4 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z8.4
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z8.4 F4000
            G39.3 S1
            G0 Z8.4 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X136.421 Y138.502 F42000
G1 Z8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13743
M204 S6000
G1 X137.954 Y137.954 E.05401
G1 X145.216 Y145.216 E.34069
G1 X147.345 Y144.684 E.0728
G1 X149.017 Y141.341 E.12398
G1 X142.95 Y135.274 E.2846
G1 X142.95 Y133.646 E.05401
M204 S10000
G1 X151.178 Y106.45 F42000
G1 F13743
M204 S6000
G1 X149.55 Y106.45 E.05401
G1 X142.95 Y113.05 E.30959
G1 X142.95 Y112.246 E.02664
G1 X152.05 Y121.346 E.42687
G1 X152.05 Y119.302 E.06779
G1 X142.95 Y128.402 E.42687
G1 X142.95 Y127.598 E.02664
G1 X151.576 Y136.224 E.40463
G1 X152.05 Y135.276 E.03516
G1 X152.05 Y134.654 E.02062
G1 X140.245 Y146.459 E.5538
G1 X139.076 Y146.752 E.03997
G1 X132.298 Y139.974 E.31795
G1 X130.867 Y140.485 E.05042
G1 X123.065 Y148.287 E.36598
G1 X125.99 Y149.018 E.10001
G1 X113.193 Y136.221 E.60034
G1 X113.05 Y136.17 E.00505
G1 X113.05 Y136.078 E.00306
G1 X103.95 Y126.978 E.42687
G1 X103.95 Y129.022 E.06779
G1 X113.05 Y119.922 E.42687
G1 X113.05 Y120.726 E.02664
G1 X103.95 Y111.626 E.42687
G1 X103.95 Y113.67 E.06779
G1 X111.17 Y106.45 E.33869
G1 X106.45 Y106.45 E.15656
G1 X113.05 Y113.05 E.30959
G1 X113.05 Y112.247 E.02664
G1 X103.95 Y121.346 E.42687
G1 X103.95 Y119.302 E.06779
G1 X113.05 Y128.402 E.42687
G1 X113.05 Y127.598 E.02664
M73 P78 R4
G1 X104.424 Y136.224 E.40463
G1 X103.95 Y135.276 E.03516
G1 X103.95 Y134.654 E.02062
G1 X115.755 Y146.459 E.5538
G1 X116.924 Y146.752 E.03997
G1 X123.702 Y139.974 E.31795
G1 X125.133 Y140.485 E.05042
G1 X132.935 Y148.287 E.36598
G1 X130.01 Y149.018 E.10001
G1 X142.807 Y136.221 E.60034
G1 X142.95 Y136.17 E.00505
G1 X142.95 Y136.078 E.00306
G1 X152.05 Y126.978 E.42687
G1 X152.05 Y129.022 E.06779
G1 X142.95 Y119.922 E.42687
G1 X142.95 Y120.726 E.02664
G1 X152.05 Y111.626 E.42687
G1 X152.05 Y113.67 E.06779
G1 X144.83 Y106.45 E.33869
G1 X143.202 Y106.45 E.05401
; WIPE_START
G1 F15476.087
G1 X144.83 Y106.45 E-.61876
G1 X145.093 Y106.713 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X139.25 Y111.624 Z8.4 F42000
G1 X113.05 Y133.646 Z8.4
G1 Z8
G1 E.8 F1800
G1 F13743
M204 S6000
G1 X113.05 Y135.274 E.05401
G1 X106.983 Y141.341 E.2846
G1 X108.655 Y144.684 E.12398
G1 X110.784 Y145.216 E.0728
G1 X118.046 Y137.954 E.34069
G1 X119.579 Y138.502 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 8.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X118.046 Y137.954 E-.61876
G1 X117.783 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 41/50
; update layer progress
M73 L41
M991 S0 P40 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z8.4 I.111 J1.212 P1  F42000
G1 X142.554 Y135.941 Z8.4
G1 Z8.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13882
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z8.6 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z8.6
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z8.6 F4000
            G39.3 S1
            G0 Z8.6 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.95 Y133.646 F42000
G1 Z8.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13882
M204 S6000
G1 X142.95 Y135.274 E.05401
G1 X149.017 Y141.341 E.2846
G1 X147.345 Y144.684 E.12398
G1 X145.216 Y145.216 E.0728
G1 X137.954 Y137.954 E.34069
G1 X136.421 Y138.502 E.05401
; WIPE_START
G1 F15476.087
G1 X137.954 Y137.954 E-.61876
G1 X138.217 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.585 Y138.334 Z8.6 F42000
G1 X119.579 Y138.502 Z8.6
G1 Z8.2
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X118.046 Y137.954 E.05401
G1 X110.784 Y145.216 E.34069
G1 X108.655 Y144.684 E.0728
G1 X106.983 Y141.341 E.12398
G1 X113.05 Y135.274 E.2846
G1 X113.05 Y133.646 E.05401
; WIPE_START
G1 F15476.087
G1 X113.05 Y135.274 E-.61876
G1 X112.787 Y135.537 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.303 Y130.262 Z8.6 F42000
G1 X143.202 Y106.45 Z8.6
G1 Z8.2
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X144.83 Y106.45 E.05401
G1 X152.05 Y113.67 E.33869
G1 X152.05 Y111.626 E.06779
G1 X142.95 Y120.726 E.42687
G1 X142.95 Y119.922 E.02664
G1 X152.05 Y129.022 E.42687
G1 X152.05 Y126.978 E.06779
G1 X142.95 Y136.078 E.42687
G1 X142.95 Y136.17 E.00306
G1 X142.807 Y136.221 E.00505
G1 X130.01 Y149.018 E.60034
G1 X132.935 Y148.287 E.10001
G1 X125.133 Y140.485 E.36598
G1 X123.702 Y139.974 E.05042
G1 X116.924 Y146.752 E.31795
G1 X115.755 Y146.459 E.03997
G1 X103.95 Y134.654 E.5538
G1 X103.95 Y135.276 E.02062
G1 X104.424 Y136.224 E.03516
G1 X113.05 Y127.598 E.40463
G1 X113.05 Y128.402 E.02664
G1 X103.95 Y119.302 E.42687
G1 X103.95 Y121.346 E.06779
G1 X113.05 Y112.247 E.42687
G1 X113.05 Y113.05 E.02664
G1 X106.45 Y106.45 E.30959
G1 X111.17 Y106.45 E.15656
G1 X103.95 Y113.67 E.33869
G1 X103.95 Y111.626 E.06779
G1 X113.05 Y120.726 E.42687
G1 X113.05 Y119.922 E.02664
G1 X103.95 Y129.022 E.42687
G1 X103.95 Y126.978 E.06779
G1 X113.05 Y136.078 E.42687
G1 X113.05 Y136.17 E.00306
G1 X113.193 Y136.221 E.00505
G1 X125.99 Y149.018 E.60034
G1 X123.065 Y148.287 E.10001
G1 X130.867 Y140.485 E.36598
G1 X132.298 Y139.974 E.05042
G1 X139.076 Y146.752 E.31795
G1 X140.245 Y146.459 E.03997
G1 X152.05 Y134.654 E.5538
G1 X152.05 Y135.276 E.02062
M73 P79 R4
G1 X151.576 Y136.224 E.03516
G1 X142.95 Y127.598 E.40463
G1 X142.95 Y128.402 E.02664
G1 X152.05 Y119.302 E.42687
G1 X152.05 Y121.346 E.06779
G1 X142.95 Y112.246 E.42687
G1 X142.95 Y113.05 E.02664
G1 X149.55 Y106.45 E.30959
G1 X151.178 Y106.45 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 8.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X149.55 Y106.45 E-.61876
G1 X149.287 Y106.713 E-.14125
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 42/50
; update layer progress
M73 L42
M991 S0 P41 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z8.6 I-1.186 J-.273 P1  F42000
G1 X142.554 Y135.941 Z8.6
G1 Z8.4
M73 P79 R3
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13743
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z8.8 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z8.8
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z8.8 F4000
            G39.3 S1
            G0 Z8.8 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X136.421 Y138.502 F42000
G1 Z8.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13743
M204 S6000
G1 X137.954 Y137.954 E.05401
G1 X145.216 Y145.216 E.34069
G1 X147.345 Y144.684 E.0728
G1 X149.017 Y141.341 E.12398
G1 X142.95 Y135.274 E.2846
G1 X142.95 Y133.646 E.05401
M204 S10000
G1 X151.178 Y106.45 F42000
G1 F13743
M204 S6000
G1 X149.55 Y106.45 E.05401
G1 X142.95 Y113.05 E.30959
G1 X142.95 Y112.246 E.02664
G1 X152.05 Y121.346 E.42687
G1 X152.05 Y119.302 E.06779
G1 X142.95 Y128.402 E.42687
G1 X142.95 Y127.598 E.02664
G1 X151.576 Y136.224 E.40463
G1 X152.05 Y135.276 E.03516
G1 X152.05 Y134.654 E.02062
G1 X140.245 Y146.459 E.5538
G1 X139.076 Y146.752 E.03997
G1 X132.298 Y139.974 E.31795
G1 X130.867 Y140.485 E.05042
G1 X123.065 Y148.287 E.36598
G1 X125.99 Y149.018 E.10001
G1 X113.193 Y136.221 E.60034
G1 X113.05 Y136.17 E.00505
G1 X113.05 Y136.078 E.00306
G1 X103.95 Y126.978 E.42687
G1 X103.95 Y129.022 E.06779
G1 X113.05 Y119.922 E.42687
G1 X113.05 Y120.726 E.02664
G1 X103.95 Y111.626 E.42687
G1 X103.95 Y113.67 E.06779
G1 X111.17 Y106.45 E.33869
G1 X106.45 Y106.45 E.15656
G1 X113.05 Y113.05 E.30959
G1 X113.05 Y112.247 E.02664
G1 X103.95 Y121.346 E.42687
G1 X103.95 Y119.302 E.06779
G1 X113.05 Y128.402 E.42687
G1 X113.05 Y127.598 E.02664
G1 X104.424 Y136.224 E.40463
G1 X103.95 Y135.276 E.03516
G1 X103.95 Y134.654 E.02062
G1 X115.755 Y146.459 E.5538
G1 X116.924 Y146.752 E.03997
G1 X123.702 Y139.974 E.31795
G1 X125.133 Y140.485 E.05042
G1 X132.935 Y148.287 E.36598
G1 X130.01 Y149.018 E.10001
G1 X142.807 Y136.221 E.60034
G1 X142.95 Y136.17 E.00505
G1 X142.95 Y136.078 E.00306
G1 X152.05 Y126.978 E.42687
G1 X152.05 Y129.022 E.06779
G1 X142.95 Y119.922 E.42687
G1 X142.95 Y120.726 E.02664
G1 X152.05 Y111.626 E.42687
G1 X152.05 Y113.67 E.06779
G1 X144.83 Y106.45 E.33869
G1 X143.202 Y106.45 E.05401
; WIPE_START
G1 F15476.087
G1 X144.83 Y106.45 E-.61876
G1 X145.093 Y106.713 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X139.25 Y111.624 Z8.8 F42000
G1 X113.05 Y133.646 Z8.8
G1 Z8.4
G1 E.8 F1800
G1 F13743
M204 S6000
G1 X113.05 Y135.274 E.05401
G1 X106.983 Y141.341 E.2846
G1 X108.655 Y144.684 E.12398
G1 X110.784 Y145.216 E.0728
G1 X118.046 Y137.954 E.34069
G1 X119.579 Y138.502 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 8.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X118.046 Y137.954 E-.61876
G1 X117.783 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 43/50
; update layer progress
M73 L43
M991 S0 P42 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z8.8 I.111 J1.212 P1  F42000
G1 X142.554 Y135.941 Z8.8
G1 Z8.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13882
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
M73 P80 R3
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z9 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z9
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z9 F4000
            G39.3 S1
            G0 Z9 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.95 Y133.646 F42000
G1 Z8.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13882
M204 S6000
G1 X142.95 Y135.274 E.05401
G1 X149.017 Y141.341 E.2846
G1 X147.345 Y144.684 E.12398
G1 X145.216 Y145.216 E.0728
G1 X137.954 Y137.954 E.34069
G1 X136.421 Y138.502 E.05401
; WIPE_START
G1 F15476.087
G1 X137.954 Y137.954 E-.61876
G1 X138.217 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X130.585 Y138.334 Z9 F42000
G1 X119.579 Y138.502 Z9
G1 Z8.6
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X118.046 Y137.954 E.05401
G1 X110.784 Y145.216 E.34069
G1 X108.655 Y144.684 E.0728
G1 X106.983 Y141.341 E.12398
G1 X113.05 Y135.274 E.2846
G1 X113.05 Y133.646 E.05401
; WIPE_START
G1 F15476.087
G1 X113.05 Y135.274 E-.61876
G1 X112.787 Y135.537 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X118.303 Y130.262 Z9 F42000
G1 X143.202 Y106.45 Z9
G1 Z8.6
G1 E.8 F1800
G1 F13882
M204 S6000
G1 X144.83 Y106.45 E.05401
G1 X152.05 Y113.67 E.33869
G1 X152.05 Y111.626 E.06779
G1 X142.95 Y120.726 E.42687
G1 X142.95 Y119.922 E.02664
G1 X152.05 Y129.022 E.42687
G1 X152.05 Y126.978 E.06779
G1 X142.95 Y136.078 E.42687
G1 X142.95 Y136.17 E.00306
G1 X142.807 Y136.221 E.00505
G1 X130.01 Y149.018 E.60034
G1 X132.935 Y148.287 E.10001
G1 X125.133 Y140.485 E.36598
G1 X123.702 Y139.974 E.05042
G1 X116.924 Y146.752 E.31795
G1 X115.755 Y146.459 E.03997
G1 X103.95 Y134.654 E.5538
G1 X103.95 Y135.276 E.02062
G1 X104.424 Y136.224 E.03516
G1 X113.05 Y127.598 E.40463
G1 X113.05 Y128.402 E.02664
G1 X103.95 Y119.302 E.42687
G1 X103.95 Y121.346 E.06779
G1 X113.05 Y112.247 E.42687
G1 X113.05 Y113.05 E.02664
G1 X106.45 Y106.45 E.30959
G1 X111.17 Y106.45 E.15656
G1 X103.95 Y113.67 E.33869
G1 X103.95 Y111.626 E.06779
G1 X113.05 Y120.726 E.42687
G1 X113.05 Y119.922 E.02664
G1 X103.95 Y129.022 E.42687
G1 X103.95 Y126.978 E.06779
G1 X113.05 Y136.078 E.42687
G1 X113.05 Y136.17 E.00306
G1 X113.193 Y136.221 E.00505
G1 X125.99 Y149.018 E.60034
G1 X123.065 Y148.287 E.10001
G1 X130.867 Y140.485 E.36598
G1 X132.298 Y139.974 E.05042
G1 X139.076 Y146.752 E.31795
G1 X140.245 Y146.459 E.03997
G1 X152.05 Y134.654 E.5538
G1 X152.05 Y135.276 E.02062
G1 X151.576 Y136.224 E.03516
G1 X142.95 Y127.598 E.40463
G1 X142.95 Y128.402 E.02664
G1 X152.05 Y119.302 E.42687
G1 X152.05 Y121.346 E.06779
G1 X142.95 Y112.246 E.42687
G1 X142.95 Y113.05 E.02664
G1 X149.55 Y106.45 E.30959
G1 X151.178 Y106.45 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 8.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X149.55 Y106.45 E-.61876
G1 X149.287 Y106.713 E-.14125
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 44/50
; update layer progress
M73 L44
M991 S0 P43 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z9 I-1.186 J-.273 P1  F42000
G1 X142.554 Y135.941 Z9
G1 Z8.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F13743
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
M73 P81 R3
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z9.2 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z9.2
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z9.2 F4000
            G39.3 S1
            G0 Z9.2 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X136.421 Y138.502 F42000
G1 Z8.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13743
M204 S6000
G1 X137.954 Y137.954 E.05401
G1 X145.216 Y145.216 E.34069
G1 X147.345 Y144.684 E.0728
G1 X149.017 Y141.341 E.12398
G1 X142.95 Y135.274 E.2846
G1 X142.95 Y133.646 E.05401
M204 S10000
G1 X151.178 Y106.45 F42000
G1 F13743
M204 S6000
G1 X149.55 Y106.45 E.05401
G1 X142.95 Y113.05 E.30959
G1 X142.95 Y112.246 E.02664
G1 X152.05 Y121.346 E.42687
G1 X152.05 Y119.302 E.06779
G1 X142.95 Y128.402 E.42687
G1 X142.95 Y127.598 E.02664
G1 X151.576 Y136.224 E.40463
G1 X152.05 Y135.276 E.03516
G1 X152.05 Y134.654 E.02062
G1 X140.245 Y146.459 E.5538
G1 X139.076 Y146.752 E.03997
G1 X132.298 Y139.974 E.31795
G1 X130.867 Y140.485 E.05042
G1 X123.065 Y148.287 E.36598
G1 X125.99 Y149.018 E.10001
G1 X113.193 Y136.221 E.60034
G1 X113.05 Y136.17 E.00505
G1 X113.05 Y136.078 E.00306
G1 X103.95 Y126.978 E.42687
G1 X103.95 Y129.022 E.06779
G1 X113.05 Y119.922 E.42687
G1 X113.05 Y120.726 E.02664
G1 X103.95 Y111.626 E.42687
G1 X103.95 Y113.67 E.06779
G1 X111.17 Y106.45 E.33869
G1 X106.45 Y106.45 E.15656
G1 X113.05 Y113.05 E.30959
G1 X113.05 Y112.247 E.02664
G1 X103.95 Y121.346 E.42687
G1 X103.95 Y119.302 E.06779
G1 X113.05 Y128.402 E.42687
G1 X113.05 Y127.598 E.02664
G1 X104.424 Y136.224 E.40463
G1 X103.95 Y135.276 E.03516
G1 X103.95 Y134.654 E.02062
G1 X115.755 Y146.459 E.5538
G1 X116.924 Y146.752 E.03997
G1 X123.702 Y139.974 E.31795
G1 X125.133 Y140.485 E.05042
G1 X132.935 Y148.287 E.36598
G1 X130.01 Y149.018 E.10001
G1 X142.807 Y136.221 E.60034
G1 X142.95 Y136.17 E.00505
G1 X142.95 Y136.078 E.00306
G1 X152.05 Y126.978 E.42687
G1 X152.05 Y129.022 E.06779
G1 X142.95 Y119.922 E.42687
G1 X142.95 Y120.726 E.02664
G1 X152.05 Y111.626 E.42687
G1 X152.05 Y113.67 E.06779
G1 X144.83 Y106.45 E.33869
G1 X143.202 Y106.45 E.05401
; WIPE_START
G1 F15476.087
G1 X144.83 Y106.45 E-.61876
G1 X145.093 Y106.713 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X139.25 Y111.624 Z9.2 F42000
G1 X113.05 Y133.646 Z9.2
G1 Z8.8
G1 E.8 F1800
G1 F13743
M204 S6000
G1 X113.05 Y135.274 E.05401
G1 X106.983 Y141.341 E.2846
G1 X108.655 Y144.684 E.12398
G1 X110.784 Y145.216 E.0728
G1 X118.046 Y137.954 E.34069
G1 X119.579 Y138.502 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 9
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X118.046 Y137.954 E-.61876
G1 X117.783 Y138.217 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 45/50
; update layer progress
M73 L45
M991 S0 P44 ;notify layer change
M106 S198.9
; OBJECT_ID: 97
M204 S10000
G17
G3 Z9.2 I.111 J1.212 P1  F42000
G1 X142.554 Y135.941 Z9.2
G1 Z9
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z9.4 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z9.4
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z9.4 F4000
            G39.3 S1
            G0 Z9.4 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X150.566 Y137.399 F42000
G1 Z9
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
M204 S6000
G1 X151.295 Y135.943 E.05401
G1 X143.327 Y127.976 E.37375
G1 X143.327 Y128.024 E.00162
G1 X151.673 Y119.679 E.39148
G1 X151.673 Y120.969 E.04277
G1 X143.327 Y112.624 E.39148
M73 P82 R3
G1 X143.327 Y112.673 E.00162
G1 X149.173 Y106.827 E.2742
G1 X145.207 Y106.827 E.13153
G1 X151.673 Y113.293 E.3033
G1 X151.673 Y112.003 E.04277
G1 X143.327 Y120.348 E.39148
G1 X143.327 Y120.3 E.00162
G1 X151.673 Y128.645 E.39148
G1 X151.673 Y127.355 E.04277
G1 X143.327 Y135.7 E.39148
G1 X143.327 Y135.652 E.00162
G1 X148.736 Y141.06 E.25372
G1 X147.086 Y144.36 E.1224
G1 X144.905 Y144.905 E.07455
G1 X138.249 Y138.249 E.31225
G1 X136.716 Y138.797 E.05401
M204 S10000
G1 X152.035 Y135.235 F42000
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.389479
G1 F3000;_EXTRUDE_SET_SPEED
M204 S6000
G1 X152.018 Y135.306 E.00207
G1 X147.368 Y144.606 E.29364
G1 X147.264 Y144.689 E.00376
G1 X128.039 Y149.496 E.55965
G1 X127.961 Y149.496 E.00218
G1 X108.736 Y144.689 E.55965
G1 X108.632 Y144.606 E.00376
G1 X103.982 Y135.306 E.29364
G1 X103.965 Y135.235 E.00207
G1 X103.965 Y106.624 E.80797
G1 X103.992 Y106.492 E.0038
G1 X104.124 Y106.465 E.0038
G1 X112.876 Y106.465 E.24716
G1 X113.008 Y106.492 E.0038
G1 X113.035 Y106.624 E.0038
G1 X113.035 Y136.068 E.8315
G2 X113.141 Y136.218 I.111 J.034 E.00598
G1 X127.946 Y141.505 E.44398
G1 X128.054 Y141.505 E.00302
G1 X142.859 Y136.218 E.44398
G2 X142.965 Y136.068 I-.005 J-.116 E.00598
G1 X142.965 Y106.624 E.8315
G1 X142.992 Y106.492 E.0038
G1 X143.124 Y106.465 E.0038
G1 X151.876 Y106.465 E.24716
G1 X152.008 Y106.492 E.0038
G1 X152.035 Y106.624 E.0038
G1 X152.035 Y135.175 E.80628
; Slow Down End
; WIPE_START
G1 X152.035 Y133.175 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X144.513 Y134.466 Z9.4 F42000
G1 X119.284 Y138.797 Z9.4
G1 Z9
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
M204 S6000
G1 X117.751 Y138.249 E.05401
G1 X111.095 Y144.905 E.31225
G1 X108.914 Y144.36 E.07455
G1 X107.264 Y141.06 E.1224
G1 X112.672 Y135.652 E.25372
G1 X112.672 Y135.7 E.00162
G1 X104.327 Y127.355 E.39148
G1 X104.327 Y128.645 E.04277
G1 X112.672 Y120.3 E.39148
G1 X112.673 Y120.348 E.00162
G1 X104.327 Y112.003 E.39148
G1 X104.327 Y113.293 E.04277
G1 X110.793 Y106.827 E.3033
G1 X106.827 Y106.827 E.13153
G1 X112.673 Y112.673 E.2742
G1 X112.672 Y112.624 E.00162
G1 X104.327 Y120.969 E.39148
G1 X104.327 Y119.679 E.04277
G1 X112.672 Y128.024 E.39148
G1 X112.672 Y127.976 E.00162
G1 X104.705 Y135.943 E.37375
G1 X105.434 Y137.399 E.05401
M204 S10000
G1 X104.327 Y133.403 F42000
G1 F15476.087
M204 S6000
G1 X104.327 Y135.031 E.05401
G1 X115.237 Y145.941 E.51179
G1 X117.235 Y146.44 E.06833
G1 X123.407 Y140.269 E.28951
G1 X125.756 Y141.108 E.08276
G1 X132.624 Y147.976 E.32216
G1 X130.528 Y148.5 E.07165
G1 X142.184 Y136.844 E.54679
G1 X143.327 Y136.435 E.04028
G1 X143.327 Y136.021 E.01373
; WIPE_START
G1 X143.327 Y136.435 E-.15733
G1 X142.184 Y136.844 E-.46143
G1 X141.921 Y137.107 E-.14124
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X134.294 Y136.824 Z9.4 F42000
G1 X112.672 Y136.021 Z9.4
G1 Z9
G1 E.8 F1800
G1 F15476.087
M204 S6000
G1 X112.672 Y136.435 E.01373
G1 X113.816 Y136.844 E.04028
G1 X125.472 Y148.5 E.54679
G1 X123.376 Y147.976 E.07165
G1 X130.244 Y141.108 E.32216
G1 X132.593 Y140.269 E.08276
G1 X138.765 Y146.44 E.28951
G1 X140.763 Y145.941 E.06833
G1 X151.673 Y135.031 E.51179
G1 X151.673 Y133.403 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 9.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X151.673 Y135.031 E-.61876
G1 X151.41 Y135.294 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 46/50
; update layer progress
M73 L46
M991 S0 P45 ;notify layer change
M106 S173.4
; OBJECT_ID: 97
M204 S10000
G17
G3 Z9.4 I-.089 J-1.214 P1  F42000
G1 X142.554 Y135.941 Z9.4
G1 Z9.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
M106 S255
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
M73 P83 R3
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z9.6 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z9.6
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z9.6 F4000
            G39.3 S1
            G0 Z9.6 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.769 Y135.85 F42000
G1 Z9.2
G1 E.8 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.4014
; LAYER_HEIGHT: 0.4
G1 F3000
M204 S6000
G1 X152.028 Y126.591 E.67512
G1 X152.028 Y125.953 E.03291
G1 X142.972 Y135.009 E.66035
G1 X142.972 Y134.371 E.03291
G1 X152.028 Y125.314 E.66035
G1 X152.028 Y124.676 E.03291
G1 X142.972 Y133.732 E.66035
G1 X142.972 Y133.094 E.03291
G1 X152.028 Y124.038 E.66035
G1 X152.028 Y123.399 E.03291
G1 X142.972 Y132.456 E.66035
G1 X142.972 Y131.817 E.03291
G1 X152.028 Y122.761 E.66035
G1 X152.028 Y122.122 E.03291
G1 X142.972 Y131.179 E.66035
G1 X142.972 Y130.54 E.03291
G1 X152.028 Y121.484 E.66035
G1 X152.028 Y120.846 E.03291
G1 X142.972 Y129.902 E.66035
G1 X142.972 Y129.264 E.03291
G1 X152.028 Y120.207 E.66035
G1 X152.028 Y119.569 E.03291
G1 X142.972 Y128.625 E.66035
G1 X142.972 Y127.987 E.03291
G1 X152.028 Y118.931 E.66035
G1 X152.028 Y118.292 E.03291
G1 X142.972 Y127.349 E.66035
G1 X142.972 Y126.71 E.03291
G1 X152.028 Y117.654 E.66035
G1 X152.028 Y117.015 E.03291
G1 X142.972 Y126.072 E.66035
G1 X142.972 Y125.433 E.03291
G1 X152.028 Y116.377 E.66035
G1 X152.028 Y115.739 E.03291
G1 X142.972 Y124.795 E.66035
G1 X142.972 Y124.157 E.03291
G1 X152.028 Y115.1 E.66035
G1 X152.028 Y114.462 E.03291
G1 X142.972 Y123.518 E.66035
G1 X142.972 Y122.88 E.03291
G1 X152.028 Y113.824 E.66035
G1 X152.028 Y113.185 E.03291
G1 X142.972 Y122.242 E.66035
G1 X142.972 Y121.603 E.03291
G1 X152.028 Y112.547 E.66035
G1 X152.028 Y111.908 E.03291
G1 X142.972 Y120.965 E.66035
G1 X142.972 Y120.326 E.03291
G1 X152.028 Y111.27 E.66035
G1 X152.028 Y110.632 E.03291
G1 X142.972 Y119.688 E.66035
G1 X142.972 Y119.05 E.03291
G1 X152.028 Y109.993 E.66035
G1 X152.028 Y109.355 E.03291
G1 X142.972 Y118.411 E.66035
G1 X142.972 Y117.773 E.03291
G1 X152.028 Y108.717 E.66035
G1 X152.028 Y108.078 E.03291
G1 X142.972 Y117.135 E.66035
G1 X142.972 Y116.496 E.03291
G1 X152.028 Y107.44 E.66035
G1 X152.028 Y106.801 E.03291
G1 X142.972 Y115.858 E.66035
G1 X142.972 Y115.219 E.03291
G1 X151.719 Y106.472 E.63784
G1 X151.081 Y106.472 E.03291
G1 X142.972 Y114.581 E.59129
G1 X142.972 Y113.943 E.03291
G1 X150.443 Y106.472 E.54475
G1 X149.804 Y106.472 E.03291
G1 X142.972 Y113.304 E.4982
G1 X142.972 Y112.666 E.03291
G1 X149.166 Y106.472 E.45165
G1 X148.528 Y106.472 E.03291
G1 X142.972 Y112.028 E.4051
G1 X142.972 Y111.389 E.03291
G1 X147.889 Y106.472 E.35856
G1 X147.251 Y106.472 E.03291
G1 X142.972 Y110.751 E.31201
G1 X142.972 Y110.112 E.03291
G1 X146.612 Y106.472 E.26546
G1 X145.974 Y106.472 E.03291
G1 X142.972 Y109.474 E.21891
G1 X142.972 Y108.836 E.03291
G1 X145.336 Y106.472 E.17237
G1 X144.697 Y106.472 E.03291
G1 X142.972 Y108.197 E.12582
G1 X142.972 Y107.559 E.03291
G1 X144.059 Y106.472 E.07927
G1 X143.421 Y106.472 E.03291
G1 X142.769 Y107.123 E.04749
M106 S173.4
M106 S255
; WIPE_START
G1 X143.421 Y106.472 E-.35
G1 X144.059 Y106.472 E-.24258
G1 X143.747 Y106.783 E-.16742
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X136.116 Y106.683 Z9.6 F42000
G1 X104.682 Y106.269 Z9.6
G1 Z9.2
G1 E.8 F1800
G1 F3000
M204 S6000
G1 X103.972 Y106.98 E.0518
G1 X103.972 Y107.618 E.03291
G1 X105.118 Y106.472 E.08358
G1 X105.756 Y106.472 E.03291
G1 X103.972 Y108.256 E.13013
G1 X103.972 Y108.895 E.03291
G1 X106.395 Y106.472 E.17667
G1 X107.033 Y106.472 E.03291
G1 X103.972 Y109.533 E.22322
G1 X103.972 Y110.172 E.03291
G1 X107.672 Y106.472 E.26977
G1 X108.31 Y106.472 E.03291
G1 X103.972 Y110.81 E.31632
G1 X103.972 Y111.448 E.03291
G1 X108.948 Y106.472 E.36286
G1 X109.587 Y106.472 E.03291
G1 X103.972 Y112.087 E.40941
G1 X103.972 Y112.725 E.03291
G1 X110.225 Y106.472 E.45596
M73 P84 R3
G1 X110.863 Y106.472 E.03291
G1 X103.972 Y113.363 E.50251
G1 X103.972 Y114.002 E.03291
G1 X111.502 Y106.472 E.54905
G1 X112.14 Y106.472 E.03291
G1 X103.972 Y114.64 E.5956
G1 X103.972 Y115.279 E.03291
G1 X112.779 Y106.472 E.64215
G1 X113.028 Y106.472 E.01287
G1 X113.028 Y106.861 E.02004
G1 X103.972 Y115.917 E.66035
G1 X103.972 Y116.555 E.03291
G1 X113.028 Y107.499 E.66035
G1 X113.028 Y108.137 E.03291
G1 X103.972 Y117.194 E.66035
G1 X103.972 Y117.832 E.03291
G1 X113.028 Y108.776 E.66035
G1 X113.028 Y109.414 E.03291
G1 X103.972 Y118.47 E.66035
G1 X103.972 Y119.109 E.03291
G1 X113.028 Y110.052 E.66035
G1 X113.028 Y110.691 E.03291
G1 X103.972 Y119.747 E.66035
G1 X103.972 Y120.386 E.03291
G1 X113.028 Y111.329 E.66035
G1 X113.028 Y111.968 E.03291
G1 X103.972 Y121.024 E.66035
G1 X103.972 Y121.662 E.03291
G1 X113.028 Y112.606 E.66035
G1 X113.028 Y113.244 E.03291
M73 P84 R2
G1 X103.972 Y122.301 E.66035
G1 X103.972 Y122.939 E.03291
G1 X113.028 Y113.883 E.66035
G1 X113.028 Y114.521 E.03291
G1 X103.972 Y123.577 E.66035
G1 X103.972 Y124.216 E.03291
G1 X113.028 Y115.159 E.66035
G1 X113.028 Y115.798 E.03291
G1 X103.972 Y124.854 E.66035
G1 X103.972 Y125.493 E.03291
G1 X113.028 Y116.436 E.66035
G1 X113.028 Y117.075 E.03291
G1 X103.972 Y126.131 E.66035
G1 X103.972 Y126.769 E.03291
G1 X113.028 Y117.713 E.66035
G1 X113.028 Y118.351 E.03291
G1 X103.972 Y127.408 E.66035
G1 X103.972 Y128.046 E.03291
G1 X113.028 Y118.99 E.66035
G1 X113.028 Y119.628 E.03291
G1 X103.972 Y128.684 E.66035
G1 X103.972 Y129.323 E.03291
G1 X113.028 Y120.266 E.66035
G1 X113.028 Y120.905 E.03291
G1 X103.972 Y129.961 E.66035
G1 X103.972 Y130.6 E.03291
G1 X113.028 Y121.543 E.66035
G1 X113.028 Y122.182 E.03291
G1 X103.972 Y131.238 E.66035
G1 X103.972 Y131.876 E.03291
G1 X113.028 Y122.82 E.66035
G1 X113.028 Y123.458 E.03291
G1 X103.972 Y132.515 E.66035
G1 X103.972 Y133.153 E.03291
G1 X113.028 Y124.097 E.66035
G1 X113.028 Y124.735 E.03291
G1 X103.972 Y133.791 E.66035
G1 X103.972 Y134.43 E.03291
G1 X113.028 Y125.373 E.66035
G1 X113.028 Y126.012 E.03291
G1 X103.972 Y135.068 E.66035
G1 X103.972 Y135.271 E.01043
G1 X104.117 Y135.561 E.01676
G1 X113.028 Y126.65 E.64975
G1 X113.028 Y127.289 E.03291
G1 X104.33 Y135.987 E.63424
G1 X104.543 Y136.412 E.02453
G1 X113.028 Y127.927 E.61872
G1 X113.028 Y128.565 E.03291
G1 X104.755 Y136.838 E.60321
G1 X104.968 Y137.264 E.02453
G1 X113.028 Y129.204 E.58769
G1 X113.028 Y129.842 E.03291
G1 X105.181 Y137.689 E.57218
G1 X105.394 Y138.115 E.02453
G1 X113.028 Y130.48 E.55666
G1 X113.028 Y131.119 E.03291
G1 X105.607 Y138.54 E.54114
G1 X105.819 Y138.966 E.02453
G1 X113.028 Y131.757 E.52563
G1 X113.028 Y132.396 E.03291
G1 X106.032 Y139.391 E.51011
G1 X106.245 Y139.817 E.02453
G1 X113.028 Y133.034 E.4946
G1 X113.028 Y133.672 E.03291
G1 X106.458 Y140.243 E.47908
G1 X106.671 Y140.668 E.02453
G1 X113.028 Y134.311 E.46357
G1 X113.028 Y134.949 E.03291
G1 X106.883 Y141.094 E.44805
G1 X107.096 Y141.519 E.02453
G1 X113.028 Y135.587 E.43253
G1 X113.028 Y136.185 E.0308
G1 X113.058 Y136.196 E.00165
G1 X107.309 Y141.945 E.41922
G1 X107.522 Y142.371 E.02453
G1 X113.529 Y136.364 E.438
G1 X113.999 Y136.532 E.02575
G1 X107.735 Y142.796 E.45678
G1 X107.947 Y143.222 E.02453
M73 P85 R2
G1 X114.47 Y136.7 E.47557
G1 X114.94 Y136.868 E.02575
G1 X108.16 Y143.647 E.49435
G1 X108.373 Y144.073 E.02453
G1 X115.41 Y137.036 E.51313
G1 X115.881 Y137.204 E.02575
G1 X108.586 Y144.498 E.53191
G1 X108.669 Y144.666 E.00963
G1 X108.979 Y144.743 E.01648
G1 X116.351 Y137.372 E.5375
G1 X116.821 Y137.54 E.02575
G1 X109.49 Y144.871 E.53456
G1 X110.001 Y144.999 E.02714
G1 X117.292 Y137.708 E.53162
G1 X117.762 Y137.876 E.02575
G1 X110.512 Y145.126 E.52868
G1 X111.022 Y145.254 E.02714
G1 X118.233 Y138.044 E.52574
G1 X118.703 Y138.212 E.02575
G1 X111.533 Y145.382 E.5228
G1 X112.044 Y145.509 E.02714
G1 X119.173 Y138.38 E.51986
G1 X119.644 Y138.548 E.02575
G1 X112.554 Y145.637 E.51692
G1 X113.065 Y145.765 E.02714
G1 X120.114 Y138.716 E.51398
G1 X120.584 Y138.884 E.02575
G1 X113.576 Y145.892 E.51104
G1 X114.086 Y146.02 E.02714
G1 X121.055 Y139.052 E.5081
G1 X121.525 Y139.22 E.02575
G1 X114.597 Y146.148 E.50516
G1 X115.108 Y146.275 E.02714
G1 X121.996 Y139.388 E.50222
G1 X122.466 Y139.555 E.02575
G1 X115.619 Y146.403 E.49928
G1 X116.129 Y146.531 E.02714
G1 X122.936 Y139.723 E.49635
G1 X123.407 Y139.891 E.02575
G1 X116.64 Y146.658 E.49341
G1 X117.151 Y146.786 E.02714
G1 X123.877 Y140.059 E.49047
G1 X124.348 Y140.227 E.02575
G1 X117.661 Y146.914 E.48753
G1 X118.172 Y147.041 E.02714
G1 X124.818 Y140.395 E.48459
G1 X125.288 Y140.563 E.02575
G1 X118.683 Y147.169 E.48164
G1 X119.193 Y147.297 E.02714
G1 X125.759 Y140.731 E.47871
G1 X126.229 Y140.899 E.02575
G1 X119.704 Y147.424 E.47577
G1 X120.215 Y147.552 E.02714
G1 X126.699 Y141.067 E.47283
G1 X127.17 Y141.235 E.02575
G1 X120.726 Y147.68 E.46989
G1 X121.236 Y147.807 E.02714
G1 X127.64 Y141.403 E.46695
G1 X128 Y141.532 E.0197
G1 X128.233 Y141.449 E.01278
G1 X121.747 Y147.935 E.47297
G1 X122.258 Y148.063 E.02714
G1 X129.227 Y141.094 E.50813
G1 X130.22 Y140.739 E.05437
G1 X122.768 Y148.19 E.54331
G1 X123.279 Y148.318 E.02714
G1 X131.213 Y140.385 E.57847
G1 X132.206 Y140.03 E.05437
G1 X123.79 Y148.446 E.61364
G1 X124.3 Y148.573 E.02714
G1 X133.199 Y139.675 E.64881
G1 X134.192 Y139.321 E.05437
G1 X124.811 Y148.701 E.68398
G1 X125.322 Y148.829 E.02714
G1 X135.185 Y138.966 E.71915
G1 X136.178 Y138.611 E.05437
G1 X125.833 Y148.956 E.75432
G1 X126.343 Y149.084 E.02714
G1 X137.171 Y138.257 E.78949
G1 X138.164 Y137.902 E.05437
G1 X126.854 Y149.212 E.82466
G1 X127.365 Y149.339 E.02714
G1 X139.157 Y137.547 E.85983
G1 X140.15 Y137.193 E.05437
G1 X127.875 Y149.467 E.895
G1 X128 Y149.498 E.00662
M73 P86 R2
G1 X128.644 Y149.337 E.0342
G1 X141.143 Y136.838 E.9114
G1 X142.136 Y136.483 E.05437
G1 X129.495 Y149.125 E.92174
G1 X130.346 Y148.912 E.04524
G1 X152.028 Y127.229 E1.58098
G1 X152.028 Y127.868 E.03291
G1 X131.197 Y148.699 E1.51892
G1 X132.048 Y148.486 E.04524
G1 X152.028 Y128.506 E1.45685
G1 X152.028 Y129.145 E.03291
G1 X132.899 Y148.273 E1.39479
G1 X133.751 Y148.061 E.04524
G1 X152.028 Y129.783 E1.33273
G1 X152.028 Y130.421 E.03291
G1 X134.602 Y147.848 E1.27066
G1 X135.453 Y147.635 E.04524
G1 X152.028 Y131.06 E1.2086
G1 X152.028 Y131.698 E.03291
G1 X136.304 Y147.422 E1.14654
G1 X137.155 Y147.209 E.04524
G1 X152.028 Y132.336 E1.08447
G1 X152.028 Y132.975 E.03291
G1 X138.006 Y146.997 E1.02241
G1 X138.858 Y146.784 E.04524
G1 X152.028 Y133.613 E.96035
G1 X152.028 Y134.252 E.03291
G1 X139.709 Y146.571 E.89828
G1 X140.56 Y146.358 E.04524
G1 X152.028 Y134.89 E.83622
G1 X152.028 Y135.271 E.01962
G1 X151.77 Y135.786 E.02972
G1 X141.411 Y146.146 E.75536
G1 X142.262 Y145.933 E.04524
G1 X151.132 Y137.063 E.64675
G1 X150.494 Y138.34 E.0736
G1 X143.113 Y145.72 E.53814
G1 X143.965 Y145.507 E.04524
G1 X149.855 Y139.616 E.42953
G1 X149.217 Y140.893 E.0736
G1 X144.816 Y145.294 E.32092
G1 X145.667 Y145.082 E.04524
G1 X148.579 Y142.17 E.21231
G1 X147.94 Y143.447 E.0736
G1 X146.24 Y145.147 E.12399
M106 S173.4
; CHANGE_LAYER
; Z_HEIGHT: 9.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F3000
G1 X147.654 Y143.733 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 47/50
; update layer progress
M73 L47
M991 S0 P46 ;notify layer change
M106 S196.35
; OBJECT_ID: 97
M204 S10000
G17
G3 Z9.6 I1.018 J-.667 P1  F42000
G1 X142.554 Y135.941 Z9.6
G1 Z9.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z9.8 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z9.8
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z9.8 F4000
            G39.3 S1
            G0 Z9.8 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X125.244 Y149.022 F42000
G1 Z9.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42104
G1 F15000
M204 S6000
G1 X103.935 Y127.713 E.92853
G1 X103.935 Y128.248 E.01648
G1 X124.298 Y148.61 E.8873
G1 X123.585 Y148.432 E.02264
G1 X103.935 Y128.782 E.85624
G1 X103.935 Y129.317 E.01648
G1 X122.872 Y148.254 E.82517
G1 X122.159 Y148.076 E.02264
G1 X103.935 Y129.852 E.7941
G1 X103.935 Y130.387 E.01648
G1 X121.446 Y147.897 E.76303
G1 X120.733 Y147.719 E.02264
G1 X103.935 Y130.921 E.73196
G1 X103.935 Y131.456 E.01648
M73 P87 R2
G1 X120.02 Y147.541 E.70089
G1 X119.307 Y147.363 E.02264
G1 X103.935 Y131.991 E.66983
G1 X103.935 Y132.526 E.01648
G1 X118.594 Y147.184 E.63876
G1 X117.881 Y147.006 E.02264
G1 X103.935 Y133.06 E.60769
G1 X103.935 Y133.595 E.01648
G1 X117.168 Y146.828 E.57662
G1 X116.455 Y146.65 E.02264
G1 X103.935 Y134.13 E.54555
G1 X103.935 Y134.665 E.01648
G1 X115.742 Y146.471 E.51448
G1 X115.029 Y146.293 E.02264
G1 X103.935 Y135.199 E.48342
G1 X103.935 Y135.279 E.00246
G1 X104.39 Y136.189 E.03134
G1 X114.316 Y146.115 E.43253
G1 X113.603 Y145.937 E.02264
G1 X104.925 Y137.258 E.37816
G1 X105.46 Y138.328 E.03684
G1 X112.89 Y145.758 E.32379
G1 X112.177 Y145.58 E.02264
G1 X105.994 Y139.397 E.26942
G1 X106.529 Y140.467 E.03684
G1 X111.464 Y145.402 E.21505
G1 X110.751 Y145.224 E.02264
G1 X107.064 Y141.536 E.16068
G1 X107.599 Y142.606 E.03684
G1 X110.038 Y145.045 E.10631
G1 X109.325 Y144.867 E.02264
G1 X107.754 Y143.296 E.06848
M204 S10000
G1 X113.234 Y107.066 F42000
G1 F15000
M204 S6000
G1 X112.603 Y106.435 E.0275
G1 X112.069 Y106.435 E.01648
G1 X113.065 Y107.431 E.0434
G1 X113.065 Y107.966 E.01648
G1 X111.534 Y106.435 E.0667
G1 X110.999 Y106.435 E.01648
G1 X113.065 Y108.501 E.09001
G1 X113.065 Y109.036 E.01648
G1 X110.464 Y106.435 E.11331
G1 X109.93 Y106.435 E.01648
G1 X113.065 Y109.57 E.13661
G1 X113.065 Y110.105 E.01648
G1 X109.395 Y106.435 E.15991
G1 X108.86 Y106.435 E.01648
G1 X113.065 Y110.64 E.18321
G1 X113.065 Y111.175 E.01648
G1 X108.325 Y106.435 E.20651
G1 X107.791 Y106.435 E.01648
G1 X113.065 Y111.709 E.22981
G1 X113.065 Y112.244 E.01648
G1 X107.256 Y106.435 E.25311
G1 X106.721 Y106.435 E.01648
G1 X113.065 Y112.779 E.27642
G1 X113.065 Y113.314 E.01648
G1 X106.186 Y106.435 E.29972
G1 X105.652 Y106.435 E.01648
G1 X113.065 Y113.848 E.32302
G1 X113.065 Y114.383 E.01648
G1 X105.117 Y106.435 E.34632
G1 X104.582 Y106.435 E.01648
G1 X113.065 Y114.918 E.36962
G1 X113.065 Y115.453 E.01648
G1 X104.047 Y106.435 E.39292
G1 X103.935 Y106.435 E.00346
G1 X103.935 Y106.858 E.01302
G1 X113.065 Y115.987 E.39781
G1 X113.065 Y116.522 E.01648
G1 X103.935 Y107.393 E.39781
G1 X103.935 Y107.927 E.01648
G1 X113.065 Y117.057 E.39781
M73 P88 R2
G1 X113.065 Y117.591 E.01648
G1 X103.935 Y108.462 E.39781
G1 X103.935 Y108.997 E.01648
G1 X113.065 Y118.126 E.39781
G1 X113.065 Y118.661 E.01648
G1 X103.935 Y109.532 E.39781
G1 X103.935 Y110.066 E.01648
G1 X113.065 Y119.196 E.39781
G1 X113.065 Y119.73 E.01648
G1 X103.935 Y110.601 E.39781
G1 X103.935 Y111.136 E.01648
G1 X113.065 Y120.265 E.39781
G1 X113.065 Y120.8 E.01648
G1 X103.935 Y111.671 E.39781
G1 X103.935 Y112.205 E.01648
G1 X113.065 Y121.335 E.39781
G1 X113.065 Y121.869 E.01648
G1 X103.935 Y112.74 E.39781
G1 X103.935 Y113.275 E.01648
G1 X113.065 Y122.404 E.39781
G1 X113.065 Y122.939 E.01648
G1 X103.935 Y113.81 E.39781
G1 X103.935 Y114.344 E.01648
G1 X113.065 Y123.474 E.39781
G1 X113.065 Y124.008 E.01648
G1 X103.935 Y114.879 E.39781
G1 X103.935 Y115.414 E.01648
G1 X113.065 Y124.543 E.39781
G1 X113.065 Y125.078 E.01648
G1 X103.935 Y115.949 E.39781
G1 X103.935 Y116.483 E.01648
G1 X113.065 Y125.613 E.39781
G1 X113.065 Y126.147 E.01648
G1 X103.935 Y117.018 E.39781
G1 X103.935 Y117.553 E.01648
G1 X113.065 Y126.682 E.39781
G1 X113.065 Y127.217 E.01648
G1 X103.935 Y118.087 E.39781
G1 X103.935 Y118.622 E.01648
G1 X113.065 Y127.752 E.39781
G1 X113.065 Y128.286 E.01648
G1 X103.935 Y119.157 E.39781
G1 X103.935 Y119.692 E.01648
G1 X113.065 Y128.821 E.39781
G1 X113.065 Y129.356 E.01648
G1 X103.935 Y120.226 E.39781
G1 X103.935 Y120.761 E.01648
G1 X113.065 Y129.891 E.39781
G1 X113.065 Y130.425 E.01648
G1 X103.935 Y121.296 E.39781
G1 X103.935 Y121.831 E.01648
G1 X113.065 Y130.96 E.39781
G1 X113.065 Y131.495 E.01648
G1 X103.935 Y122.365 E.39781
G1 X103.935 Y122.9 E.01648
G1 X113.065 Y132.03 E.39781
G1 X113.065 Y132.564 E.01648
G1 X103.935 Y123.435 E.39781
G1 X103.935 Y123.97 E.01648
G1 X113.065 Y133.099 E.39781
G1 X113.065 Y133.634 E.01648
G1 X103.935 Y124.504 E.39781
G1 X103.935 Y125.039 E.01648
G1 X113.065 Y134.168 E.39781
G1 X113.065 Y134.703 E.01648
G1 X103.935 Y125.574 E.39781
G1 X103.935 Y126.109 E.01648
G1 X113.065 Y135.238 E.39781
G1 X113.065 Y135.773 E.01648
G1 X103.935 Y126.643 E.39781
G1 X103.935 Y127.178 E.01648
G1 X125.724 Y148.967 E.94944
G1 X126.437 Y149.145 E.02264
G1 X113.666 Y136.374 E.55651
G1 X114.498 Y136.671 E.02722
G1 X127.15 Y149.323 E.55133
G1 X127.863 Y149.502 E.02264
G1 X115.329 Y136.968 E.54615
G1 X116.161 Y137.265 E.02722
G1 X128.346 Y149.449 E.53093
G1 X128.773 Y149.343 E.01359
G1 X116.993 Y137.562 E.51333
G1 X117.825 Y137.859 E.02722
G1 X129.201 Y149.236 E.49572
G1 X129.629 Y149.129 E.01359
G1 X118.657 Y138.156 E.47812
G1 X119.488 Y138.453 E.02722
G1 X130.057 Y149.022 E.46051
G1 X130.485 Y148.915 E.01359
G1 X120.32 Y138.75 E.44291
G1 X121.152 Y139.047 E.02722
G1 X130.912 Y148.808 E.4253
G1 X131.34 Y148.701 E.01359
G1 X121.984 Y139.345 E.4077
G1 X122.816 Y139.642 E.02722
G1 X131.768 Y148.594 E.39009
G1 X132.196 Y148.487 E.01359
G1 X123.648 Y139.939 E.37249
G1 X124.479 Y140.236 E.02722
G1 X132.624 Y148.38 E.35488
G1 X133.051 Y148.273 E.01359
G1 X125.311 Y140.533 E.33727
G1 X126.143 Y140.83 E.02722
G1 X133.479 Y148.166 E.31967
G1 X133.907 Y148.059 E.01359
G1 X126.975 Y141.127 E.30206
G1 X127.807 Y141.424 E.02722
G1 X134.335 Y147.952 E.28446
G1 X134.763 Y147.845 E.01359
G1 X128.302 Y141.385 E.2815
G1 X128.696 Y141.244 E.01289
G1 X135.19 Y147.738 E.28297
G1 X135.618 Y147.631 E.01359
G1 X129.09 Y141.104 E.28444
G1 X129.485 Y140.963 E.01289
G1 X136.046 Y147.524 E.28591
G1 X136.474 Y147.417 E.01359
G1 X129.879 Y140.822 E.28738
G1 X130.273 Y140.682 E.01289
G1 X136.902 Y147.311 E.28886
G1 X137.329 Y147.204 E.01359
G1 X130.667 Y140.541 E.29033
G1 X131.061 Y140.4 E.01289
G1 X137.757 Y147.097 E.2918
G1 X138.185 Y146.99 E.01359
G1 X131.455 Y140.259 E.29327
G1 X131.849 Y140.119 E.01289
G1 X138.613 Y146.883 E.29474
G1 X139.04 Y146.776 E.01359
G1 X132.243 Y139.978 E.29621
G1 X132.637 Y139.837 E.01289
G1 X139.468 Y146.669 E.29769
G1 X139.896 Y146.562 E.01359
G1 X133.031 Y139.696 E.29916
G1 X133.425 Y139.556 E.01289
G1 X140.324 Y146.455 E.30063
G1 X140.752 Y146.348 E.01359
G1 X133.819 Y139.415 E.3021
G1 X134.213 Y139.274 E.01289
G1 X141.179 Y146.241 E.30357
G1 X141.607 Y146.134 E.01359
G1 X134.607 Y139.134 E.30504
G1 X135.001 Y138.993 E.01289
G1 X142.035 Y146.027 E.30652
G1 X142.463 Y145.92 E.01359
G1 X135.395 Y138.852 E.30799
G1 X135.789 Y138.711 E.01289
G1 X142.891 Y145.813 E.30946
G1 X143.318 Y145.706 E.01359
G1 X136.183 Y138.571 E.31093
G1 X136.577 Y138.43 E.01289
G1 X143.746 Y145.599 E.3124
G1 X144.174 Y145.492 E.01359
G1 X136.971 Y138.289 E.31387
G1 X137.365 Y138.149 E.01289
G1 X144.602 Y145.385 E.31535
G1 X145.03 Y145.278 E.01359
G1 X137.759 Y138.008 E.31682
G1 X138.153 Y137.867 E.01289
G1 X145.457 Y145.172 E.31829
G1 X145.885 Y145.065 E.01359
G1 X138.547 Y137.726 E.31976
G1 X138.941 Y137.586 E.01289
G1 X146.313 Y144.958 E.32123
G1 X146.741 Y144.851 E.01359
G1 X139.335 Y137.445 E.3227
G1 X139.729 Y137.304 E.01289
G1 X147.169 Y144.744 E.32418
G1 X147.356 Y144.697 E.00595
G1 X147.456 Y144.496 E.00691
G1 X140.123 Y137.163 E.31953
G1 X140.517 Y137.023 E.01289
M73 P89 R2
G1 X147.634 Y144.14 E.31013
G1 X147.813 Y143.783 E.01228
G1 X140.911 Y136.882 E.30073
G1 X141.305 Y136.741 E.01289
G1 X147.991 Y143.427 E.29133
G1 X148.169 Y143.07 E.01228
G1 X141.699 Y136.601 E.28192
G1 X142.093 Y136.46 E.01289
G1 X148.347 Y142.714 E.27252
G1 X148.526 Y142.357 E.01228
G1 X142.487 Y136.319 E.26312
G1 X142.881 Y136.178 E.01289
G1 X148.704 Y142.001 E.25372
G1 X148.882 Y141.644 E.01228
G1 X142.935 Y135.698 E.25913
G1 X142.935 Y135.163 E.01648
G1 X149.06 Y141.288 E.26689
G1 X149.239 Y140.932 E.01228
G1 X142.935 Y134.628 E.27466
G1 X142.935 Y134.094 E.01648
G1 X149.417 Y140.575 E.28243
G1 X149.595 Y140.219 E.01228
G1 X142.935 Y133.559 E.29019
G1 X142.935 Y133.024 E.01648
G1 X149.773 Y139.862 E.29796
G1 X149.952 Y139.506 E.01228
G1 X142.935 Y132.489 E.30573
G1 X142.935 Y131.955 E.01648
G1 X150.13 Y139.149 E.31349
G1 X150.308 Y138.793 E.01228
G1 X142.935 Y131.42 E.32126
G1 X142.935 Y130.885 E.01648
G1 X150.486 Y138.436 E.32903
G1 X150.664 Y138.08 E.01228
G1 X142.935 Y130.35 E.3368
G1 X142.935 Y129.816 E.01648
G1 X150.843 Y137.723 E.34456
G1 X151.021 Y137.367 E.01228
G1 X142.935 Y129.281 E.35233
G1 X142.935 Y128.746 E.01648
G1 X151.199 Y137.01 E.3601
G1 X151.377 Y136.654 E.01228
G1 X142.935 Y128.211 E.36786
G1 X142.935 Y127.677 E.01648
G1 X151.556 Y136.297 E.37563
G1 X151.734 Y135.941 E.01228
G1 X142.935 Y127.142 E.3834
G1 X142.935 Y126.607 E.01648
G1 X151.912 Y135.584 E.39117
G1 X152.065 Y135.279 E.0105
G1 X152.065 Y135.202 E.00238
G1 X142.935 Y126.072 E.39781
G1 X142.935 Y125.538 E.01648
G1 X152.065 Y134.667 E.39781
G1 X152.065 Y134.132 E.01648
G1 X142.935 Y125.003 E.39781
G1 X142.935 Y124.468 E.01648
G1 X152.065 Y133.598 E.39781
G1 X152.065 Y133.063 E.01648
G1 X142.935 Y123.933 E.39781
G1 X142.935 Y123.399 E.01648
G1 X152.065 Y132.528 E.39781
G1 X152.065 Y131.993 E.01648
G1 X142.935 Y122.864 E.39781
G1 X142.935 Y122.329 E.01648
G1 X152.065 Y131.459 E.39781
G1 X152.065 Y130.924 E.01648
G1 X142.935 Y121.795 E.39781
G1 X142.935 Y121.26 E.01648
G1 X152.065 Y130.389 E.39781
G1 X152.065 Y129.854 E.01648
G1 X142.935 Y120.725 E.39781
G1 X142.935 Y120.19 E.01648
G1 X152.065 Y129.32 E.39781
G1 X152.065 Y128.785 E.01648
G1 X142.935 Y119.656 E.39781
G1 X142.935 Y119.121 E.01648
G1 X152.065 Y128.25 E.39781
G1 X152.065 Y127.715 E.01648
G1 X142.935 Y118.586 E.39781
G1 X142.935 Y118.051 E.01648
G1 X152.065 Y127.181 E.39781
G1 X152.065 Y126.646 E.01648
G1 X142.935 Y117.517 E.39781
G1 X142.935 Y116.982 E.01648
G1 X152.065 Y126.111 E.39781
G1 X152.065 Y125.576 E.01648
G1 X142.935 Y116.447 E.39781
G1 X142.935 Y115.912 E.01648
G1 X152.065 Y125.042 E.39781
G1 X152.065 Y124.507 E.01648
G1 X142.935 Y115.378 E.39781
G1 X142.935 Y114.843 E.01648
G1 X152.065 Y123.972 E.39781
G1 X152.065 Y123.437 E.01648
G1 X142.935 Y114.308 E.39781
G1 X142.935 Y113.773 E.01648
G1 X152.065 Y122.903 E.39781
G1 X152.065 Y122.368 E.01648
G1 X142.935 Y113.239 E.39781
G1 X142.935 Y112.704 E.01648
G1 X152.065 Y121.833 E.39781
G1 X152.065 Y121.298 E.01648
G1 X142.935 Y112.169 E.39781
G1 X142.935 Y111.634 E.01648
G1 X152.065 Y120.764 E.39781
G1 X152.065 Y120.229 E.01648
G1 X142.935 Y111.1 E.39781
G1 X142.935 Y110.565 E.01648
G1 X152.065 Y119.694 E.39781
G1 X152.065 Y119.16 E.01648
G1 X142.935 Y110.03 E.39781
G1 X142.935 Y109.495 E.01648
G1 X152.065 Y118.625 E.39781
G1 X152.065 Y118.09 E.01648
G1 X142.935 Y108.961 E.39781
G1 X142.935 Y108.426 E.01648
G1 X152.065 Y117.555 E.39781
G1 X152.065 Y117.021 E.01648
G1 X142.935 Y107.891 E.39781
G1 X142.935 Y107.356 E.01648
G1 X152.065 Y116.486 E.39781
G1 X152.065 Y115.951 E.01648
G1 X142.935 Y106.822 E.39781
G1 X142.935 Y106.435 E.01191
G1 X143.084 Y106.435 E.00457
G1 X152.065 Y115.416 E.39134
G1 X152.065 Y114.882 E.01648
G1 X143.618 Y106.435 E.36804
G1 X144.153 Y106.435 E.01648
G1 X152.065 Y114.347 E.34474
G1 X152.065 Y113.812 E.01648
G1 X144.688 Y106.435 E.32144
G1 X145.223 Y106.435 E.01648
G1 X152.065 Y113.277 E.29814
G1 X152.065 Y112.743 E.01648
G1 X145.757 Y106.435 E.27484
G1 X146.292 Y106.435 E.01648
G1 X152.065 Y112.208 E.25154
M73 P89 R1
G1 X152.065 Y111.673 E.01648
G1 X146.827 Y106.435 E.22824
G1 X147.362 Y106.435 E.01648
G1 X152.065 Y111.138 E.20493
G1 X152.065 Y110.604 E.01648
G1 X147.896 Y106.435 E.18163
G1 X148.431 Y106.435 E.01648
G1 X152.065 Y110.069 E.15833
G1 X152.065 Y109.534 E.01648
G1 X148.966 Y106.435 E.13503
G1 X149.501 Y106.435 E.01648
G1 X152.065 Y108.999 E.11173
G1 X152.065 Y108.465 E.01648
G1 X150.035 Y106.435 E.08843
G1 X150.57 Y106.435 E.01648
G1 X152.065 Y107.93 E.06513
G1 X152.065 Y107.395 E.01648
G1 X151.105 Y106.435 E.04183
G1 X151.64 Y106.435 E.01648
G1 X152.234 Y107.03 E.02592
; CHANGE_LAYER
; Z_HEIGHT: 9.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X151.64 Y106.435 E-.31965
G1 X151.105 Y106.435 E-.20321
G1 X151.546 Y106.877 E-.23715
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 48/50
; update layer progress
M73 L48
M991 S0 P47 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z9.8 I-1.163 J-.36 P1  F42000
G1 X142.554 Y135.941 Z9.8
G1 Z9.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z10 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z10
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z10 F4000
            G39.3 S1
            G0 Z10 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X142.766 Y135.943 F42000
G1 Z9.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42104
G1 F15000
M204 S6000
G1 X152.065 Y126.644 E.4052
G1 X152.065 Y126.109 E.01648
G1 X142.935 Y135.238 E.39781
G1 X142.935 Y134.704 E.01648
G1 X152.065 Y125.574 E.39781
G1 X152.065 Y125.04 E.01648
G1 X142.935 Y134.169 E.39781
G1 X142.935 Y133.634 E.01648
G1 X152.065 Y124.505 E.39781
G1 X152.065 Y123.97 E.01648
G1 X142.935 Y133.099 E.39781
G1 X142.935 Y132.565 E.01648
G1 X152.065 Y123.435 E.39781
G1 X152.065 Y122.901 E.01648
G1 X142.935 Y132.03 E.39781
G1 X142.935 Y131.495 E.01648
G1 X152.065 Y122.366 E.39781
G1 X152.065 Y121.831 E.01648
G1 X142.935 Y130.96 E.39781
G1 X142.935 Y130.426 E.01648
G1 X152.065 Y121.296 E.39781
M73 P90 R1
G1 X152.065 Y120.762 E.01648
G1 X142.935 Y129.891 E.39781
G1 X142.935 Y129.356 E.01648
G1 X152.065 Y120.227 E.39781
G1 X152.065 Y119.692 E.01648
G1 X142.935 Y128.821 E.39781
G1 X142.935 Y128.287 E.01648
G1 X152.065 Y119.157 E.39781
G1 X152.065 Y118.623 E.01648
G1 X142.935 Y127.752 E.39781
G1 X142.935 Y127.217 E.01648
G1 X152.065 Y118.088 E.39781
G1 X152.065 Y117.553 E.01648
G1 X142.935 Y126.682 E.39781
G1 X142.935 Y126.148 E.01648
G1 X152.065 Y117.018 E.39781
G1 X152.065 Y116.484 E.01648
G1 X142.935 Y125.613 E.39781
G1 X142.935 Y125.078 E.01648
G1 X152.065 Y115.949 E.39781
G1 X152.065 Y115.414 E.01648
G1 X142.935 Y124.544 E.39781
G1 X142.935 Y124.009 E.01648
G1 X152.065 Y114.879 E.39781
G1 X152.065 Y114.345 E.01648
G1 X142.935 Y123.474 E.39781
G1 X142.935 Y122.939 E.01648
G1 X152.065 Y113.81 E.39781
G1 X152.065 Y113.275 E.01648
G1 X142.935 Y122.405 E.39781
G1 X142.935 Y121.87 E.01648
G1 X152.065 Y112.74 E.39781
G1 X152.065 Y112.206 E.01648
G1 X142.935 Y121.335 E.39781
G1 X142.935 Y120.8 E.01648
G1 X152.065 Y111.671 E.39781
G1 X152.065 Y111.136 E.01648
G1 X142.935 Y120.266 E.39781
G1 X142.935 Y119.731 E.01648
G1 X152.065 Y110.602 E.39781
G1 X152.065 Y110.067 E.01648
G1 X142.935 Y119.196 E.39781
G1 X142.935 Y118.661 E.01648
G1 X152.065 Y109.532 E.39781
G1 X152.065 Y108.997 E.01648
G1 X142.935 Y118.127 E.39781
G1 X142.935 Y117.592 E.01648
G1 X152.065 Y108.463 E.39781
G1 X152.065 Y107.928 E.01648
G1 X142.935 Y117.057 E.39781
G1 X142.935 Y116.522 E.01648
G1 X152.065 Y107.393 E.39781
G1 X152.065 Y106.858 E.01648
G1 X142.935 Y115.988 E.39781
G1 X142.935 Y115.453 E.01648
G1 X151.953 Y106.435 E.39294
G1 X151.418 Y106.435 E.01648
G1 X142.935 Y114.918 E.36964
G1 X142.935 Y114.383 E.01648
G1 X150.883 Y106.435 E.34634
G1 X150.349 Y106.435 E.01648
G1 X142.935 Y113.849 E.32304
G1 X142.935 Y113.314 E.01648
G1 X149.814 Y106.435 E.29973
G1 X149.279 Y106.435 E.01648
G1 X142.935 Y112.779 E.27643
G1 X142.935 Y112.244 E.01648
G1 X148.744 Y106.435 E.25313
G1 X148.21 Y106.435 E.01648
G1 X142.935 Y111.71 E.22983
G1 X142.935 Y111.175 E.01648
G1 X147.675 Y106.435 E.20653
G1 X147.14 Y106.435 E.01648
G1 X142.935 Y110.64 E.18323
G1 X142.935 Y110.105 E.01648
G1 X146.605 Y106.435 E.15993
G1 X146.071 Y106.435 E.01648
G1 X142.935 Y109.571 E.13663
G1 X142.935 Y109.036 E.01648
G1 X145.536 Y106.435 E.11332
G1 X145.001 Y106.435 E.01648
G1 X142.935 Y108.501 E.09002
G1 X142.935 Y107.967 E.01648
G1 X144.467 Y106.435 E.06672
G1 X143.932 Y106.435 E.01648
G1 X142.935 Y107.432 E.04342
G1 X142.935 Y106.897 E.01648
G1 X143.567 Y106.266 E.02751
M204 S10000
G1 X146.442 Y145.1 F42000
G1 F15000
M204 S6000
G1 X147.866 Y143.676 E.06206
G1 X148.401 Y142.606 E.03684
G1 X145.962 Y145.045 E.10627
G1 X145.249 Y145.224 E.02264
G1 X148.936 Y141.537 E.16064
G1 X149.471 Y140.468 E.03684
G1 X144.536 Y145.402 E.21501
G1 X143.823 Y145.58 E.02264
G1 X150.005 Y139.398 E.26938
G1 X150.54 Y138.329 E.03684
G1 X143.11 Y145.758 E.32375
G1 X142.397 Y145.937 E.02264
G1 X151.075 Y137.259 E.37812
G1 X151.609 Y136.19 E.03684
G1 X141.684 Y146.115 E.43249
G1 X140.971 Y146.293 E.02264
G1 X152.065 Y135.2 E.48339
G1 X152.065 Y134.665 E.01648
G1 X140.258 Y146.471 E.51446
G1 X139.545 Y146.65 E.02264
G1 X152.065 Y134.13 E.54553
G1 X152.065 Y133.595 E.01648
G1 X138.832 Y146.828 E.5766
G1 X138.119 Y147.006 E.02264
G1 X152.065 Y133.061 E.60767
G1 X152.065 Y132.526 E.01648
G1 X137.406 Y147.184 E.63873
G1 X136.693 Y147.363 E.02264
G1 X152.065 Y131.991 E.6698
G1 X152.065 Y131.456 E.01648
G1 X135.98 Y147.541 E.70087
G1 X135.267 Y147.719 E.02264
G1 X152.065 Y130.922 E.73194
G1 X152.065 Y130.387 E.01648
G1 X134.554 Y147.897 E.76301
G1 X133.841 Y148.076 E.02264
G1 X152.065 Y129.852 E.79408
G1 X152.065 Y129.317 E.01648
G1 X133.128 Y148.254 E.82514
G1 X132.415 Y148.432 E.02264
G1 X152.065 Y128.783 E.85621
G1 X152.065 Y128.248 E.01648
G1 X131.702 Y148.61 E.88728
G1 X130.989 Y148.789 E.02264
G1 X152.065 Y127.713 E.91835
G1 X152.065 Y127.179 E.01648
G1 X130.276 Y148.967 E.94942
G1 X129.563 Y149.145 E.02264
G1 X142.335 Y136.374 E.55651
G1 X141.503 Y136.671 E.02722
G1 X128.85 Y149.323 E.55134
G1 X128.137 Y149.502 E.02264
G1 X140.671 Y136.968 E.54616
G1 X139.839 Y137.265 E.02722
G1 X127.655 Y149.45 E.53095
G1 X127.227 Y149.343 E.01359
G1 X139.008 Y137.562 E.51334
G1 X138.176 Y137.859 E.02722
G1 X126.799 Y149.236 E.49574
G1 X126.371 Y149.129 E.01359
G1 X137.344 Y138.156 E.47813
G1 X136.512 Y138.453 E.02722
G1 X125.943 Y149.022 E.46053
G1 X125.516 Y148.915 E.01359
G1 X135.68 Y138.75 E.44292
G1 X134.848 Y139.047 E.02722
G1 X125.088 Y148.808 E.42532
G1 X124.66 Y148.701 E.01359
G1 X134.017 Y139.344 E.40771
G1 X133.185 Y139.641 E.02722
G1 X124.232 Y148.594 E.3901
G1 X123.805 Y148.487 E.01359
G1 X132.353 Y139.939 E.3725
G1 X131.521 Y140.236 E.02722
G1 X123.377 Y148.38 E.35489
G1 X122.949 Y148.273 E.01359
G1 X130.689 Y140.533 E.33729
G1 X129.858 Y140.83 E.02722
G1 X122.521 Y148.166 E.31968
M73 P91 R1
G1 X122.093 Y148.059 E.01359
G1 X129.026 Y141.127 E.30208
G1 X128.194 Y141.424 E.02722
G1 X121.666 Y147.952 E.28447
G1 X121.238 Y147.845 E.01359
G1 X127.698 Y141.385 E.2815
G1 X127.304 Y141.245 E.01289
G1 X120.81 Y147.738 E.28297
G1 X120.382 Y147.631 E.01359
G1 X126.91 Y141.104 E.28444
G1 X126.516 Y140.963 E.01289
G1 X119.954 Y147.524 E.28591
G1 X119.527 Y147.418 E.01359
G1 X126.122 Y140.822 E.28738
G1 X125.728 Y140.682 E.01289
G1 X119.099 Y147.311 E.28885
G1 X118.671 Y147.204 E.01359
G1 X125.334 Y140.541 E.29033
G1 X124.94 Y140.4 E.01289
G1 X118.243 Y147.097 E.2918
G1 X117.815 Y146.99 E.01359
G1 X124.546 Y140.259 E.29327
G1 X124.152 Y140.119 E.01289
G1 X117.388 Y146.883 E.29474
G1 X116.96 Y146.776 E.01359
G1 X123.758 Y139.978 E.29621
G1 X123.364 Y139.837 E.01289
G1 X116.532 Y146.669 E.29768
G1 X116.104 Y146.562 E.01359
G1 X122.97 Y139.697 E.29916
G1 X122.576 Y139.556 E.01289
G1 X115.676 Y146.455 E.30063
G1 X115.249 Y146.348 E.01359
G1 X122.182 Y139.415 E.3021
G1 X121.788 Y139.274 E.01289
G1 X114.821 Y146.241 E.30357
G1 X114.393 Y146.134 E.01359
G1 X121.394 Y139.134 E.30504
G1 X120.999 Y138.993 E.01289
G1 X113.965 Y146.027 E.30651
G1 X113.537 Y145.92 E.01359
G1 X120.605 Y138.852 E.30799
G1 X120.211 Y138.712 E.01289
G1 X113.11 Y145.813 E.30946
G1 X112.682 Y145.706 E.01359
G1 X119.817 Y138.571 E.31093
G1 X119.423 Y138.43 E.01289
G1 X112.254 Y145.599 E.3124
G1 X111.826 Y145.492 E.01359
G1 X119.029 Y138.289 E.31387
G1 X118.635 Y138.149 E.01289
G1 X111.398 Y145.386 E.31534
G1 X110.971 Y145.279 E.01359
G1 X118.241 Y138.008 E.31682
G1 X117.847 Y137.867 E.01289
G1 X110.543 Y145.172 E.31829
G1 X110.115 Y145.065 E.01359
G1 X117.453 Y137.726 E.31976
G1 X117.059 Y137.586 E.01289
G1 X109.687 Y144.958 E.32123
G1 X109.26 Y144.851 E.01359
G1 X116.665 Y137.445 E.3227
G1 X116.271 Y137.304 E.01289
G1 X108.832 Y144.744 E.32417
G1 X108.644 Y144.697 E.00596
G1 X108.544 Y144.497 E.0069
G1 X115.877 Y137.164 E.31954
G1 X115.483 Y137.023 E.01289
G1 X108.366 Y144.14 E.31014
G1 X108.188 Y143.784 E.01228
G1 X115.089 Y136.882 E.30073
G1 X114.695 Y136.741 E.01289
G1 X108.009 Y143.427 E.29133
G1 X107.831 Y143.071 E.01228
G1 X114.301 Y136.601 E.28193
G1 X113.907 Y136.46 E.01289
G1 X107.653 Y142.714 E.27253
G1 X107.475 Y142.358 E.01228
G1 X113.513 Y136.319 E.26313
G1 X113.119 Y136.179 E.01289
G1 X107.296 Y142.001 E.25372
G1 X107.118 Y141.645 E.01228
G1 X113.065 Y135.698 E.25912
G1 X113.065 Y135.163 E.01648
G1 X106.94 Y141.288 E.26689
G1 X106.762 Y140.932 E.01228
G1 X113.065 Y134.629 E.27465
G1 X113.065 Y134.094 E.01648
G1 X106.583 Y140.575 E.28242
G1 X106.405 Y140.219 E.01228
G1 X113.065 Y133.559 E.29019
G1 X113.065 Y133.024 E.01648
G1 X106.227 Y139.862 E.29795
G1 X106.049 Y139.506 E.01228
G1 X113.065 Y132.49 E.30572
G1 X113.065 Y131.955 E.01648
G1 X105.87 Y139.149 E.31349
G1 X105.692 Y138.793 E.01228
G1 X113.065 Y131.42 E.32126
G1 X113.065 Y130.886 E.01648
G1 X105.514 Y138.436 E.32902
G1 X105.336 Y138.08 E.01228
G1 X113.065 Y130.351 E.33679
G1 X113.065 Y129.816 E.01648
G1 X105.157 Y137.723 E.34456
G1 X104.979 Y137.367 E.01228
G1 X113.065 Y129.281 E.35232
G1 X113.065 Y128.747 E.01648
G1 X104.801 Y137.01 E.36009
G1 X104.623 Y136.654 E.01228
G1 X113.065 Y128.212 E.36786
G1 X113.065 Y127.677 E.01648
G1 X104.444 Y136.297 E.37563
G1 X104.266 Y135.941 E.01228
G1 X113.065 Y127.142 E.38339
G1 X113.065 Y126.608 E.01648
G1 X104.088 Y135.584 E.39116
G1 X103.935 Y135.279 E.01051
G1 X103.935 Y135.202 E.00237
G1 X113.065 Y126.073 E.39781
G1 X113.065 Y125.538 E.01648
G1 X103.935 Y134.667 E.39781
G1 X103.935 Y134.133 E.01648
G1 X113.065 Y125.003 E.39781
G1 X113.065 Y124.469 E.01648
G1 X103.935 Y133.598 E.39781
G1 X103.935 Y133.063 E.01648
G1 X113.065 Y123.934 E.39781
G1 X113.065 Y123.399 E.01648
G1 X103.935 Y132.528 E.39781
G1 X103.935 Y131.994 E.01648
G1 X113.065 Y122.864 E.39781
G1 X113.065 Y122.33 E.01648
G1 X103.935 Y131.459 E.39781
G1 X103.935 Y130.924 E.01648
G1 X113.065 Y121.795 E.39781
G1 X113.065 Y121.26 E.01648
G1 X103.935 Y130.39 E.39781
G1 X103.935 Y129.855 E.01648
G1 X113.065 Y120.725 E.39781
G1 X113.065 Y120.191 E.01648
G1 X103.935 Y129.32 E.39781
G1 X103.935 Y128.785 E.01648
G1 X113.065 Y119.656 E.39781
G1 X113.065 Y119.121 E.01648
G1 X103.935 Y128.251 E.39781
G1 X103.935 Y127.716 E.01648
G1 X113.065 Y118.586 E.39781
G1 X113.065 Y118.052 E.01648
G1 X103.935 Y127.181 E.39781
G1 X103.935 Y126.646 E.01648
G1 X113.065 Y117.517 E.39781
G1 X113.065 Y116.982 E.01648
G1 X103.935 Y126.112 E.39781
G1 X103.935 Y125.577 E.01648
G1 X113.065 Y116.447 E.39781
G1 X113.065 Y115.913 E.01648
G1 X103.935 Y125.042 E.39781
G1 X103.935 Y124.507 E.01648
G1 X113.065 Y115.378 E.39781
G1 X113.065 Y114.843 E.01648
G1 X103.935 Y123.973 E.39781
G1 X103.935 Y123.438 E.01648
G1 X113.065 Y114.309 E.39781
G1 X113.065 Y113.774 E.01648
G1 X103.935 Y122.903 E.39781
G1 X103.935 Y122.368 E.01648
G1 X113.065 Y113.239 E.39781
G1 X113.065 Y112.704 E.01648
G1 X103.935 Y121.834 E.39781
G1 X103.935 Y121.299 E.01648
G1 X113.065 Y112.17 E.39781
G1 X113.065 Y111.635 E.01648
G1 X103.935 Y120.764 E.39781
G1 X103.935 Y120.229 E.01648
G1 X113.065 Y111.1 E.39781
G1 X113.065 Y110.565 E.01648
G1 X103.935 Y119.695 E.39781
G1 X103.935 Y119.16 E.01648
G1 X113.065 Y110.031 E.39781
G1 X113.065 Y109.496 E.01648
G1 X103.935 Y118.625 E.39781
G1 X103.935 Y118.09 E.01648
G1 X113.065 Y108.961 E.39781
G1 X113.065 Y108.426 E.01648
G1 X103.935 Y117.556 E.39781
G1 X103.935 Y117.021 E.01648
G1 X113.065 Y107.892 E.39781
G1 X113.065 Y107.357 E.01648
G1 X103.935 Y116.486 E.39781
G1 X103.935 Y115.951 E.01648
G1 X113.065 Y106.822 E.39781
G1 X113.065 Y106.435 E.01192
G1 X112.917 Y106.435 E.00456
G1 X103.935 Y115.417 E.39136
G1 X103.935 Y114.882 E.01648
G1 X112.382 Y106.435 E.36806
G1 X111.847 Y106.435 E.01648
G1 X103.935 Y114.347 E.34476
G1 X103.935 Y113.812 E.01648
G1 X111.312 Y106.435 E.32146
G1 X110.778 Y106.435 E.01648
G1 X103.935 Y113.278 E.29816
G1 X103.935 Y112.743 E.01648
G1 X110.243 Y106.435 E.27486
G1 X109.708 Y106.435 E.01648
G1 X103.935 Y112.208 E.25156
G1 X103.935 Y111.674 E.01648
G1 X109.174 Y106.435 E.22825
G1 X108.639 Y106.435 E.01648
G1 X103.935 Y111.139 E.20495
G1 X103.935 Y110.604 E.01648
G1 X108.104 Y106.435 E.18165
G1 X107.569 Y106.435 E.01648
G1 X103.935 Y110.069 E.15835
G1 X103.935 Y109.535 E.01648
G1 X107.035 Y106.435 E.13505
G1 X106.5 Y106.435 E.01648
G1 X103.935 Y109 E.11175
G1 X103.935 Y108.465 E.01648
G1 X105.965 Y106.435 E.08845
G1 X105.43 Y106.435 E.01648
G1 X103.935 Y107.93 E.06514
G1 X103.935 Y107.396 E.01648
G1 X104.896 Y106.435 E.04184
G1 X104.361 Y106.435 E.01648
G1 X103.766 Y107.031 E.02594
; CHANGE_LAYER
; Z_HEIGHT: 9.8
; LAYER_HEIGHT: 0.2
; WIPE_START
M73 P92 R1
G1 F15000
G1 X104.361 Y106.435 E-.31986
G1 X104.896 Y106.435 E-.20321
G1 X104.455 Y106.876 E-.23693
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 49/50
; update layer progress
M73 L49
M991 S0 P48 ;notify layer change
; OBJECT_ID: 97
M204 S10000
G17
G3 Z10 I-.738 J.968 P1  F42000
G1 X142.554 Y135.941 Z10
G1 Z9.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
M204 S6000
G1 X142.602 Y135.924 E.0017
G1 X142.602 Y106.102 E.98926
G1 X152.398 Y106.102 E.32495
G1 X152.398 Y135.358 E.97047
G1 X147.585 Y144.983 E.35697
G1 X128 Y149.879 E.66968
G1 X108.415 Y144.983 E.66968
G1 X103.602 Y135.358 E.35697
G1 X103.602 Y106.102 E.97047
G1 X113.398 Y106.102 E.32495
G1 X113.398 Y135.924 E.98926
G1 X128 Y141.139 E.51434
G1 X142.497 Y135.962 E.51065
M204 S10000
G1 X142.21 Y135.648 F42000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z10.2 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z10.2
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z10.2 F4000
            G39.3 S1
            G0 Z10.2 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X125.244 Y149.022 F42000
G1 Z9.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42104
G1 F15000
M204 S6000
G1 X103.935 Y127.713 E.92853
G1 X103.935 Y128.248 E.01648
G1 X124.298 Y148.61 E.8873
G1 X123.585 Y148.432 E.02264
G1 X103.935 Y128.782 E.85624
G1 X103.935 Y129.317 E.01648
G1 X122.872 Y148.254 E.82517
G1 X122.159 Y148.076 E.02264
G1 X103.935 Y129.852 E.7941
G1 X103.935 Y130.387 E.01648
G1 X121.446 Y147.897 E.76303
G1 X120.733 Y147.719 E.02264
G1 X103.935 Y130.921 E.73196
G1 X103.935 Y131.456 E.01648
G1 X120.02 Y147.541 E.70089
G1 X119.307 Y147.363 E.02264
G1 X103.935 Y131.991 E.66983
G1 X103.935 Y132.526 E.01648
G1 X118.594 Y147.184 E.63876
G1 X117.881 Y147.006 E.02264
G1 X103.935 Y133.06 E.60769
G1 X103.935 Y133.595 E.01648
G1 X117.168 Y146.828 E.57662
G1 X116.455 Y146.65 E.02264
G1 X103.935 Y134.13 E.54555
G1 X103.935 Y134.665 E.01648
G1 X115.742 Y146.471 E.51448
G1 X115.029 Y146.293 E.02264
G1 X103.935 Y135.199 E.48342
G1 X103.935 Y135.279 E.00246
G1 X104.39 Y136.189 E.03134
G1 X114.316 Y146.115 E.43253
G1 X113.603 Y145.937 E.02264
G1 X104.925 Y137.258 E.37816
G1 X105.46 Y138.328 E.03684
G1 X112.89 Y145.758 E.32379
G1 X112.177 Y145.58 E.02264
G1 X105.994 Y139.397 E.26942
G1 X106.529 Y140.467 E.03684
G1 X111.464 Y145.402 E.21505
G1 X110.751 Y145.224 E.02264
G1 X107.064 Y141.536 E.16068
G1 X107.599 Y142.606 E.03684
G1 X110.038 Y145.045 E.10631
G1 X109.325 Y144.867 E.02264
G1 X107.754 Y143.296 E.06848
M204 S10000
G1 X113.234 Y107.066 F42000
G1 F15000
M204 S6000
G1 X112.603 Y106.435 E.0275
G1 X112.069 Y106.435 E.01648
G1 X113.065 Y107.431 E.0434
G1 X113.065 Y107.966 E.01648
G1 X111.534 Y106.435 E.0667
G1 X110.999 Y106.435 E.01648
G1 X113.065 Y108.501 E.09001
G1 X113.065 Y109.036 E.01648
G1 X110.464 Y106.435 E.11331
G1 X109.93 Y106.435 E.01648
G1 X113.065 Y109.57 E.13661
G1 X113.065 Y110.105 E.01648
G1 X109.395 Y106.435 E.15991
G1 X108.86 Y106.435 E.01648
G1 X113.065 Y110.64 E.18321
G1 X113.065 Y111.175 E.01648
G1 X108.325 Y106.435 E.20651
G1 X107.791 Y106.435 E.01648
G1 X113.065 Y111.709 E.22981
G1 X113.065 Y112.244 E.01648
G1 X107.256 Y106.435 E.25311
G1 X106.721 Y106.435 E.01648
G1 X113.065 Y112.779 E.27642
G1 X113.065 Y113.314 E.01648
G1 X106.186 Y106.435 E.29972
G1 X105.652 Y106.435 E.01648
G1 X113.065 Y113.848 E.32302
G1 X113.065 Y114.383 E.01648
G1 X105.117 Y106.435 E.34632
G1 X104.582 Y106.435 E.01648
G1 X113.065 Y114.918 E.36962
G1 X113.065 Y115.453 E.01648
G1 X104.047 Y106.435 E.39292
G1 X103.935 Y106.435 E.00346
G1 X103.935 Y106.858 E.01302
G1 X113.065 Y115.987 E.39781
G1 X113.065 Y116.522 E.01648
G1 X103.935 Y107.393 E.39781
G1 X103.935 Y107.927 E.01648
G1 X113.065 Y117.057 E.39781
G1 X113.065 Y117.591 E.01648
G1 X103.935 Y108.462 E.39781
G1 X103.935 Y108.997 E.01648
G1 X113.065 Y118.126 E.39781
G1 X113.065 Y118.661 E.01648
G1 X103.935 Y109.532 E.39781
G1 X103.935 Y110.066 E.01648
G1 X113.065 Y119.196 E.39781
G1 X113.065 Y119.73 E.01648
G1 X103.935 Y110.601 E.39781
G1 X103.935 Y111.136 E.01648
G1 X113.065 Y120.265 E.39781
G1 X113.065 Y120.8 E.01648
G1 X103.935 Y111.671 E.39781
G1 X103.935 Y112.205 E.01648
G1 X113.065 Y121.335 E.39781
G1 X113.065 Y121.869 E.01648
G1 X103.935 Y112.74 E.39781
G1 X103.935 Y113.275 E.01648
G1 X113.065 Y122.404 E.39781
G1 X113.065 Y122.939 E.01648
G1 X103.935 Y113.81 E.39781
G1 X103.935 Y114.344 E.01648
G1 X113.065 Y123.474 E.39781
G1 X113.065 Y124.008 E.01648
G1 X103.935 Y114.879 E.39781
G1 X103.935 Y115.414 E.01648
G1 X113.065 Y124.543 E.39781
G1 X113.065 Y125.078 E.01648
G1 X103.935 Y115.949 E.39781
G1 X103.935 Y116.483 E.01648
G1 X113.065 Y125.613 E.39781
G1 X113.065 Y126.147 E.01648
M73 P93 R1
G1 X103.935 Y117.018 E.39781
G1 X103.935 Y117.553 E.01648
G1 X113.065 Y126.682 E.39781
G1 X113.065 Y127.217 E.01648
G1 X103.935 Y118.087 E.39781
G1 X103.935 Y118.622 E.01648
G1 X113.065 Y127.752 E.39781
G1 X113.065 Y128.286 E.01648
G1 X103.935 Y119.157 E.39781
G1 X103.935 Y119.692 E.01648
G1 X113.065 Y128.821 E.39781
G1 X113.065 Y129.356 E.01648
G1 X103.935 Y120.226 E.39781
G1 X103.935 Y120.761 E.01648
G1 X113.065 Y129.891 E.39781
G1 X113.065 Y130.425 E.01648
G1 X103.935 Y121.296 E.39781
G1 X103.935 Y121.831 E.01648
G1 X113.065 Y130.96 E.39781
G1 X113.065 Y131.495 E.01648
G1 X103.935 Y122.365 E.39781
G1 X103.935 Y122.9 E.01648
G1 X113.065 Y132.03 E.39781
G1 X113.065 Y132.564 E.01648
G1 X103.935 Y123.435 E.39781
G1 X103.935 Y123.97 E.01648
G1 X113.065 Y133.099 E.39781
G1 X113.065 Y133.634 E.01648
G1 X103.935 Y124.504 E.39781
G1 X103.935 Y125.039 E.01648
G1 X113.065 Y134.168 E.39781
G1 X113.065 Y134.703 E.01648
G1 X103.935 Y125.574 E.39781
G1 X103.935 Y126.109 E.01648
G1 X113.065 Y135.238 E.39781
G1 X113.065 Y135.773 E.01648
G1 X103.935 Y126.643 E.39781
G1 X103.935 Y127.178 E.01648
G1 X125.724 Y148.967 E.94944
G1 X126.437 Y149.145 E.02264
G1 X113.666 Y136.374 E.55651
G1 X114.498 Y136.671 E.02722
G1 X127.15 Y149.323 E.55133
G1 X127.863 Y149.502 E.02264
G1 X115.329 Y136.968 E.54615
G1 X116.161 Y137.265 E.02722
G1 X128.346 Y149.449 E.53093
G1 X128.773 Y149.343 E.01359
G1 X116.993 Y137.562 E.51333
G1 X117.825 Y137.859 E.02722
G1 X129.201 Y149.236 E.49572
G1 X129.629 Y149.129 E.01359
G1 X118.657 Y138.156 E.47812
G1 X119.488 Y138.453 E.02722
G1 X130.057 Y149.022 E.46051
G1 X130.485 Y148.915 E.01359
G1 X120.32 Y138.75 E.44291
G1 X121.152 Y139.047 E.02722
G1 X130.912 Y148.808 E.4253
G1 X131.34 Y148.701 E.01359
G1 X121.984 Y139.345 E.4077
G1 X122.816 Y139.642 E.02722
G1 X131.768 Y148.594 E.39009
G1 X132.196 Y148.487 E.01359
G1 X123.648 Y139.939 E.37249
G1 X124.479 Y140.236 E.02722
G1 X132.624 Y148.38 E.35488
G1 X133.051 Y148.273 E.01359
G1 X125.311 Y140.533 E.33727
G1 X126.143 Y140.83 E.02722
G1 X133.479 Y148.166 E.31967
G1 X133.907 Y148.059 E.01359
G1 X126.975 Y141.127 E.30206
G1 X127.807 Y141.424 E.02722
G1 X134.335 Y147.952 E.28446
G1 X134.763 Y147.845 E.01359
G1 X128.302 Y141.385 E.2815
G1 X128.696 Y141.244 E.01289
G1 X135.19 Y147.738 E.28297
G1 X135.618 Y147.631 E.01359
G1 X129.09 Y141.104 E.28444
G1 X129.485 Y140.963 E.01289
G1 X136.046 Y147.524 E.28591
G1 X136.474 Y147.417 E.01359
G1 X129.879 Y140.822 E.28738
G1 X130.273 Y140.682 E.01289
G1 X136.902 Y147.311 E.28886
G1 X137.329 Y147.204 E.01359
G1 X130.667 Y140.541 E.29033
G1 X131.061 Y140.4 E.01289
G1 X137.757 Y147.097 E.2918
G1 X138.185 Y146.99 E.01359
G1 X131.455 Y140.259 E.29327
G1 X131.849 Y140.119 E.01289
G1 X138.613 Y146.883 E.29474
G1 X139.04 Y146.776 E.01359
G1 X132.243 Y139.978 E.29621
G1 X132.637 Y139.837 E.01289
G1 X139.468 Y146.669 E.29769
G1 X139.896 Y146.562 E.01359
G1 X133.031 Y139.696 E.29916
G1 X133.425 Y139.556 E.01289
G1 X140.324 Y146.455 E.30063
G1 X140.752 Y146.348 E.01359
G1 X133.819 Y139.415 E.3021
G1 X134.213 Y139.274 E.01289
G1 X141.179 Y146.241 E.30357
G1 X141.607 Y146.134 E.01359
G1 X134.607 Y139.134 E.30504
G1 X135.001 Y138.993 E.01289
G1 X142.035 Y146.027 E.30652
G1 X142.463 Y145.92 E.01359
G1 X135.395 Y138.852 E.30799
G1 X135.789 Y138.711 E.01289
G1 X142.891 Y145.813 E.30946
G1 X143.318 Y145.706 E.01359
G1 X136.183 Y138.571 E.31093
G1 X136.577 Y138.43 E.01289
G1 X143.746 Y145.599 E.3124
G1 X144.174 Y145.492 E.01359
G1 X136.971 Y138.289 E.31387
G1 X137.365 Y138.149 E.01289
G1 X144.602 Y145.385 E.31535
G1 X145.03 Y145.278 E.01359
G1 X137.759 Y138.008 E.31682
G1 X138.153 Y137.867 E.01289
G1 X145.457 Y145.172 E.31829
G1 X145.885 Y145.065 E.01359
G1 X138.547 Y137.726 E.31976
G1 X138.941 Y137.586 E.01289
G1 X146.313 Y144.958 E.32123
G1 X146.741 Y144.851 E.01359
G1 X139.335 Y137.445 E.3227
G1 X139.729 Y137.304 E.01289
G1 X147.169 Y144.744 E.32418
G1 X147.356 Y144.697 E.00595
G1 X147.456 Y144.496 E.00691
G1 X140.123 Y137.163 E.31953
G1 X140.517 Y137.023 E.01289
G1 X147.634 Y144.14 E.31013
G1 X147.813 Y143.783 E.01228
G1 X140.911 Y136.882 E.30073
G1 X141.305 Y136.741 E.01289
G1 X147.991 Y143.427 E.29133
G1 X148.169 Y143.07 E.01228
G1 X141.699 Y136.601 E.28192
G1 X142.093 Y136.46 E.01289
G1 X148.347 Y142.714 E.27252
G1 X148.526 Y142.357 E.01228
G1 X142.487 Y136.319 E.26312
G1 X142.881 Y136.178 E.01289
G1 X148.704 Y142.001 E.25372
G1 X148.882 Y141.644 E.01228
G1 X142.935 Y135.698 E.25913
G1 X142.935 Y135.163 E.01648
G1 X149.06 Y141.288 E.26689
G1 X149.239 Y140.932 E.01228
G1 X142.935 Y134.628 E.27466
G1 X142.935 Y134.094 E.01648
G1 X149.417 Y140.575 E.28243
G1 X149.595 Y140.219 E.01228
G1 X142.935 Y133.559 E.29019
G1 X142.935 Y133.024 E.01648
G1 X149.773 Y139.862 E.29796
G1 X149.952 Y139.506 E.01228
G1 X142.935 Y132.489 E.30573
G1 X142.935 Y131.955 E.01648
G1 X150.13 Y139.149 E.31349
G1 X150.308 Y138.793 E.01228
G1 X142.935 Y131.42 E.32126
G1 X142.935 Y130.885 E.01648
G1 X150.486 Y138.436 E.32903
G1 X150.664 Y138.08 E.01228
G1 X142.935 Y130.35 E.3368
G1 X142.935 Y129.816 E.01648
G1 X150.843 Y137.723 E.34456
G1 X151.021 Y137.367 E.01228
G1 X142.935 Y129.281 E.35233
G1 X142.935 Y128.746 E.01648
G1 X151.199 Y137.01 E.3601
G1 X151.377 Y136.654 E.01228
G1 X142.935 Y128.211 E.36786
G1 X142.935 Y127.677 E.01648
G1 X151.556 Y136.297 E.37563
G1 X151.734 Y135.941 E.01228
G1 X142.935 Y127.142 E.3834
G1 X142.935 Y126.607 E.01648
G1 X151.912 Y135.584 E.39117
G1 X152.065 Y135.279 E.0105
G1 X152.065 Y135.202 E.00238
G1 X142.935 Y126.072 E.39781
G1 X142.935 Y125.538 E.01648
G1 X152.065 Y134.667 E.39781
G1 X152.065 Y134.132 E.01648
G1 X142.935 Y125.003 E.39781
G1 X142.935 Y124.468 E.01648
G1 X152.065 Y133.598 E.39781
G1 X152.065 Y133.063 E.01648
G1 X142.935 Y123.933 E.39781
G1 X142.935 Y123.399 E.01648
G1 X152.065 Y132.528 E.39781
G1 X152.065 Y131.993 E.01648
G1 X142.935 Y122.864 E.39781
G1 X142.935 Y122.329 E.01648
G1 X152.065 Y131.459 E.39781
G1 X152.065 Y130.924 E.01648
G1 X142.935 Y121.795 E.39781
G1 X142.935 Y121.26 E.01648
G1 X152.065 Y130.389 E.39781
G1 X152.065 Y129.854 E.01648
G1 X142.935 Y120.725 E.39781
G1 X142.935 Y120.19 E.01648
M73 P94 R1
G1 X152.065 Y129.32 E.39781
G1 X152.065 Y128.785 E.01648
G1 X142.935 Y119.656 E.39781
G1 X142.935 Y119.121 E.01648
G1 X152.065 Y128.25 E.39781
G1 X152.065 Y127.715 E.01648
G1 X142.935 Y118.586 E.39781
G1 X142.935 Y118.051 E.01648
G1 X152.065 Y127.181 E.39781
G1 X152.065 Y126.646 E.01648
G1 X142.935 Y117.517 E.39781
G1 X142.935 Y116.982 E.01648
G1 X152.065 Y126.111 E.39781
G1 X152.065 Y125.576 E.01648
G1 X142.935 Y116.447 E.39781
G1 X142.935 Y115.912 E.01648
G1 X152.065 Y125.042 E.39781
G1 X152.065 Y124.507 E.01648
G1 X142.935 Y115.378 E.39781
G1 X142.935 Y114.843 E.01648
G1 X152.065 Y123.972 E.39781
G1 X152.065 Y123.437 E.01648
G1 X142.935 Y114.308 E.39781
G1 X142.935 Y113.773 E.01648
G1 X152.065 Y122.903 E.39781
G1 X152.065 Y122.368 E.01648
G1 X142.935 Y113.239 E.39781
G1 X142.935 Y112.704 E.01648
G1 X152.065 Y121.833 E.39781
G1 X152.065 Y121.298 E.01648
G1 X142.935 Y112.169 E.39781
G1 X142.935 Y111.634 E.01648
G1 X152.065 Y120.764 E.39781
G1 X152.065 Y120.229 E.01648
G1 X142.935 Y111.1 E.39781
G1 X142.935 Y110.565 E.01648
G1 X152.065 Y119.694 E.39781
G1 X152.065 Y119.16 E.01648
G1 X142.935 Y110.03 E.39781
G1 X142.935 Y109.495 E.01648
G1 X152.065 Y118.625 E.39781
G1 X152.065 Y118.09 E.01648
G1 X142.935 Y108.961 E.39781
G1 X142.935 Y108.426 E.01648
G1 X152.065 Y117.555 E.39781
G1 X152.065 Y117.021 E.01648
G1 X142.935 Y107.891 E.39781
G1 X142.935 Y107.356 E.01648
G1 X152.065 Y116.486 E.39781
G1 X152.065 Y115.951 E.01648
G1 X142.935 Y106.822 E.39781
G1 X142.935 Y106.435 E.01191
G1 X143.084 Y106.435 E.00457
G1 X152.065 Y115.416 E.39134
G1 X152.065 Y114.882 E.01648
G1 X143.618 Y106.435 E.36804
G1 X144.153 Y106.435 E.01648
G1 X152.065 Y114.347 E.34474
G1 X152.065 Y113.812 E.01648
G1 X144.688 Y106.435 E.32144
G1 X145.223 Y106.435 E.01648
G1 X152.065 Y113.277 E.29814
G1 X152.065 Y112.743 E.01648
G1 X145.757 Y106.435 E.27484
G1 X146.292 Y106.435 E.01648
G1 X152.065 Y112.208 E.25154
G1 X152.065 Y111.673 E.01648
G1 X146.827 Y106.435 E.22824
G1 X147.362 Y106.435 E.01648
G1 X152.065 Y111.138 E.20493
G1 X152.065 Y110.604 E.01648
G1 X147.896 Y106.435 E.18163
G1 X148.431 Y106.435 E.01648
G1 X152.065 Y110.069 E.15833
G1 X152.065 Y109.534 E.01648
G1 X148.966 Y106.435 E.13503
G1 X149.501 Y106.435 E.01648
G1 X152.065 Y108.999 E.11173
G1 X152.065 Y108.465 E.01648
G1 X150.035 Y106.435 E.08843
G1 X150.57 Y106.435 E.01648
G1 X152.065 Y107.93 E.06513
G1 X152.065 Y107.395 E.01648
G1 X151.105 Y106.435 E.04183
G1 X151.64 Y106.435 E.01648
G1 X152.234 Y107.03 E.02592
; CHANGE_LAYER
; Z_HEIGHT: 10
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X151.64 Y106.435 E-.31965
G1 X151.105 Y106.435 E-.20321
G1 X151.546 Y106.877 E-.23715
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 50/50
; update layer progress
M73 L50
M991 S0 P49 ;notify layer change
M106 S193.8
; OBJECT_ID: 97
M204 S10000
G17
G3 Z10.2 I-1.158 J-.376 P1  F42000
G1 X142.21 Y135.648 Z10.2
G1 Z10
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X142.21 Y105.71 E.91991
G1 X152.79 Y105.71 E.32509
G1 X152.79 Y135.45 E.91384
G1 X147.855 Y145.32 E.33905
G1 X128 Y150.284 E.62888
G1 X108.145 Y145.32 E.62888
G1 X103.21 Y135.45 E.33905
G1 X103.21 Y105.71 E.91384
G1 X113.79 Y105.71 E.32509
G1 X113.79 Y135.648 E.91991
G1 X128 Y140.723 E.46364
G1 X142.153 Y135.668 E.4618
; WIPE_START
M204 S6000
G1 X142.157 Y133.668 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G17
G3 Z10.4 I1.217 J0 P1  F42000
;===================== date: 20250206 =====================

; don't support timelapse gcode in spiral_mode and by object sequence for I3 structure printer
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
G92 E0
G1 Z10.4
G1 X0 Y128 F18000 ; move to safe pos
G1 X-48.2 F3000 ; move to safe pos
M400
M1004 S5 P1  ; external shutter
M400 P300
M971 S11 C11 O0
G92 E0
G1 X0 F18000
M623

; SKIPTYPE: head_wrap_detect
M622.1 S1
M1002 judge_flag g39_3rd_layer_detect_flag
M622 J1
    ; enable nozzle clog detect at 3rd layer
    


    M622.1 S1
    M1002 judge_flag g39_detection_flag
    M622 J1
      
        M622.1 S0
        M1002 judge_flag g39_mass_exceed_flag
        M622 J1
        
            G392 S0
            M400
            G90
            M83
            M204 S5000
            G0 Z10.4 F4000
            G39.3 S1
            G0 Z10.4 F4000
            G392 S0
          
        M623
    
    M623
M623
; SKIPPABLE_END


G1 X147.278 Y145.25 F42000
G1 Z10
G1 E.8 F1800
; FEATURE: Top surface
G1 F12000
M204 S2000
G1 X148.039 Y144.489 E.03307
G1 X148.572 Y143.423
G1 X146.567 Y145.428 E.08714
G1 X145.856 Y145.606
G1 X149.105 Y142.356 E.14121
G1 X149.638 Y141.29
G1 X145.145 Y145.784 E.19527
G1 X144.434 Y145.961
G1 X150.172 Y140.223 E.24934
G1 X150.705 Y139.157
G1 X143.723 Y146.139 E.30341
G1 X143.012 Y146.317
G1 X151.238 Y138.09 E.35748
G1 X151.771 Y137.024
G1 X142.301 Y146.495 E.41155
G1 X141.59 Y146.672
G1 X152.305 Y135.957 E.46562
G1 X152.583 Y135.146
G1 X140.879 Y146.85 E.5086
G1 X140.168 Y147.028
G1 X152.583 Y134.613 E.53949
G1 X152.583 Y134.08
G1 X139.457 Y147.206 E.57039
G1 X138.746 Y147.383
G1 X152.583 Y133.546 E.60129
G1 X152.583 Y133.013
G1 X138.035 Y147.561 E.63218
G1 X137.324 Y147.739
G1 X152.583 Y132.48 E.66308
G1 X152.583 Y131.947
G1 X136.613 Y147.917 E.69398
G1 X135.902 Y148.094
G1 X152.583 Y131.413 E.72487
G1 X152.583 Y130.88
G1 X135.191 Y148.272 E.75577
G1 X134.48 Y148.45
G1 X152.583 Y130.347 E.78667
G1 X152.583 Y129.814
G1 X133.769 Y148.628 E.81756
G1 X133.058 Y148.805
G1 X152.583 Y129.28 E.84846
G1 X152.583 Y128.747
G1 X132.347 Y148.983 E.87936
G1 X131.635 Y149.161
G1 X152.583 Y128.214 E.91025
G1 X152.583 Y127.681
G1 X130.924 Y149.339 E.94115
G1 X130.213 Y149.516
G1 X152.583 Y127.147 E.97205
G1 X152.583 Y126.614
G1 X129.502 Y149.694 E1.00294
G1 X128.791 Y149.872
G1 X152.583 Y126.081 E1.03384
G1 X152.583 Y125.547
G1 X142.417 Y135.713 E.44173
G1 X142.417 Y135.179
G1 X152.583 Y125.014 E.44173
G1 X152.583 Y124.481
G1 X142.417 Y134.646 E.44173
G1 X142.417 Y134.113
G1 X152.583 Y123.948 E.44173
G1 X152.583 Y123.414
G1 X142.417 Y133.58 E.44173
G1 X142.417 Y133.046
G1 X152.583 Y122.881 E.44173
G1 X152.583 Y122.348
G1 X142.417 Y132.513 E.44173
G1 X142.417 Y131.98
G1 X152.583 Y121.815 E.44173
G1 X152.583 Y121.281
G1 X142.417 Y131.447 E.44173
G1 X142.417 Y130.913
G1 X152.583 Y120.748 E.44173
G1 X152.583 Y120.215
G1 X142.417 Y130.38 E.44173
M73 P94 R0
G1 X142.417 Y129.847
G1 X152.583 Y119.682 E.44173
G1 X152.583 Y119.148
G1 X142.417 Y129.314 E.44173
G1 X142.417 Y128.78
G1 X152.583 Y118.615 E.44173
G1 X152.583 Y118.082
G1 X142.417 Y128.247 E.44173
G1 X142.417 Y127.714
G1 X152.583 Y117.549 E.44173
G1 X152.583 Y117.015
G1 X142.417 Y127.181 E.44173
G1 X142.417 Y126.647
G1 X152.583 Y116.482 E.44173
G1 X152.583 Y115.949
G1 X142.417 Y126.114 E.44173
G1 X142.417 Y125.581
G1 X152.583 Y115.416 E.44173
G1 X152.583 Y114.882
G1 X142.417 Y125.048 E.44173
G1 X142.417 Y124.514
G1 X152.583 Y114.349 E.44173
G1 X152.583 Y113.816
G1 X142.417 Y123.981 E.44173
G1 X142.417 Y123.448
G1 X152.583 Y113.283 E.44173
G1 X152.583 Y112.749
G1 X142.417 Y122.915 E.44173
G1 X142.417 Y122.381
G1 X152.583 Y112.216 E.44173
G1 X152.583 Y111.683
G1 X142.417 Y121.848 E.44173
G1 X142.417 Y121.315
M73 P95 R0
G1 X152.583 Y111.15 E.44173
G1 X152.583 Y110.616
G1 X142.417 Y120.782 E.44173
G1 X142.417 Y120.248
G1 X152.583 Y110.083 E.44173
G1 X152.583 Y109.55
G1 X142.417 Y119.715 E.44173
G1 X142.417 Y119.182
G1 X152.583 Y109.017 E.44173
G1 X152.583 Y108.483
G1 X142.417 Y118.649 E.44173
G1 X142.417 Y118.115
G1 X152.583 Y107.95 E.44173
G1 X152.583 Y107.417
G1 X142.417 Y117.582 E.44173
G1 X142.417 Y117.049
G1 X152.583 Y106.883 E.44173
G1 X152.583 Y106.35
G1 X142.417 Y116.515 E.44173
G1 X142.417 Y115.982
G1 X152.482 Y105.917 E.43737
G1 X151.949 Y105.917
G1 X142.417 Y115.449 E.41419
G1 X142.417 Y114.916
G1 X151.416 Y105.917 E.39102
G1 X150.882 Y105.917
G1 X142.417 Y114.382 E.36785
G1 X142.417 Y113.849
G1 X150.349 Y105.917 E.34468
G1 X149.816 Y105.917
G1 X142.417 Y113.316 E.3215
G1 X142.417 Y112.783
G1 X149.283 Y105.917 E.29833
G1 X148.749 Y105.917
G1 X142.417 Y112.249 E.27516
G1 X142.417 Y111.716
G1 X148.216 Y105.917 E.25199
G1 X147.683 Y105.917
G1 X142.417 Y111.183 E.22881
G1 X142.417 Y110.65
G1 X147.15 Y105.917 E.20564
G1 X146.616 Y105.917
G1 X142.417 Y110.116 E.18247
G1 X142.417 Y109.583
G1 X146.083 Y105.917 E.15929
G1 X145.55 Y105.917
G1 X142.417 Y109.05 E.13612
G1 X142.417 Y108.517
G1 X145.017 Y105.917 E.11295
G1 X144.483 Y105.917
G1 X142.417 Y107.983 E.08978
G1 X142.417 Y107.45
G1 X143.95 Y105.917 E.0666
G1 X143.417 Y105.917
G1 X142.417 Y106.917 E.04343
G1 X142.417 Y106.384
G1 X142.884 Y105.917 E.02026
; WIPE_START
M204 S6000
G1 X142.417 Y106.384 E-.25054
G1 X142.417 Y106.917 E-.20264
G1 X142.988 Y106.346 E-.30682
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X142.808 Y113.976 Z10.4 F42000
G1 X142.291 Y135.839 Z10.4
G1 Z10
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X128.08 Y150.05 E.61751
G1 X127.622 Y149.975
G1 X141.461 Y136.136 E.6014
G1 X140.632 Y136.432
G1 X127.195 Y149.869 E.58389
G1 X126.768 Y149.762
G1 X139.802 Y136.728 E.56638
G1 X138.973 Y137.024
G1 X126.342 Y149.655 E.54887
G1 X125.915 Y149.549
G1 X138.143 Y137.321 E.53137
G1 X137.314 Y137.617
G1 X125.489 Y149.442 E.51386
G1 X125.062 Y149.335
G1 X136.484 Y137.913 E.49635
G1 X135.655 Y138.209
G1 X124.635 Y149.229 E.47884
G1 X124.209 Y149.122
G1 X134.825 Y138.506 E.46133
G1 X133.996 Y138.802
G1 X123.782 Y149.015 E.44382
G1 X123.356 Y148.909
G1 X133.166 Y139.098 E.42632
G1 X132.337 Y139.394
G1 X122.929 Y148.802 E.40881
G1 X122.502 Y148.695
G1 X131.507 Y139.691 E.3913
G1 X130.678 Y139.987
G1 X122.076 Y148.589 E.37379
G1 X121.649 Y148.482
G1 X129.848 Y140.283 E.35628
G1 X129.019 Y140.579
G1 X121.223 Y148.375 E.33878
G1 X120.796 Y148.269
G1 X128.189 Y140.876 E.32127
G1 X127.697 Y140.835
G1 X120.369 Y148.162 E.31841
G1 X119.943 Y148.055
G1 X127.304 Y140.695 E.31987
G1 X126.911 Y140.554
G1 X119.516 Y147.949 E.32133
M73 P96 R0
G1 X119.09 Y147.842
G1 X126.518 Y140.414 E.3228
G1 X126.125 Y140.274
G1 X118.663 Y147.736 E.32426
G1 X118.236 Y147.629
G1 X125.732 Y140.133 E.32572
G1 X125.339 Y139.993
G1 X117.81 Y147.522 E.32719
G1 X117.383 Y147.416
G1 X124.946 Y139.853 E.32865
G1 X124.553 Y139.712
G1 X116.957 Y147.309 E.33011
G1 X116.53 Y147.202
G1 X124.16 Y139.572 E.33158
G1 X123.767 Y139.432
G1 X116.103 Y147.096 E.33304
G1 X115.677 Y146.989
G1 X123.374 Y139.291 E.3345
G1 X122.982 Y139.151
G1 X115.25 Y146.882 E.33597
G1 X114.823 Y146.776
G1 X122.589 Y139.011 E.33743
G1 X122.196 Y138.87
G1 X114.397 Y146.669 E.3389
G1 X113.97 Y146.562
G1 X121.803 Y138.73 E.34036
G1 X121.41 Y138.59
G1 X113.544 Y146.456 E.34182
G1 X113.117 Y146.349
G1 X121.017 Y138.449 E.34329
G1 X120.624 Y138.309
G1 X112.69 Y146.242 E.34475
G1 X112.264 Y146.136
G1 X120.231 Y138.169 E.34621
G1 X119.838 Y138.028
G1 X111.837 Y146.029 E.34768
G1 X111.411 Y145.922
G1 X119.445 Y137.888 E.34914
G1 X119.052 Y137.748
G1 X110.984 Y145.816 E.3506
G1 X110.557 Y145.709
G1 X118.659 Y137.607 E.35207
G1 X118.266 Y137.467
G1 X110.131 Y145.602 E.35353
G1 X109.704 Y145.496
G1 X117.873 Y137.327 E.35499
G1 X117.481 Y137.186
G1 X109.278 Y145.389 E.35646
G1 X108.851 Y145.283
G1 X117.088 Y137.046 E.35792
G1 X116.695 Y136.906
G1 X108.424 Y145.176 E.35938
G1 X108.167 Y144.9
G1 X116.302 Y136.765 E.35351
G1 X115.909 Y136.625
G1 X107.989 Y144.545 E.34415
G1 X107.811 Y144.189
G1 X115.516 Y136.485 E.3348
G1 X115.123 Y136.344
G1 X107.633 Y143.834 E.32545
G1 X107.456 Y143.478
G1 X114.73 Y136.204 E.3161
G1 X114.337 Y136.064
G1 X107.278 Y143.123 E.30675
G1 X107.1 Y142.767
G1 X113.944 Y135.923 E.2974
G1 X113.583 Y135.752
G1 X106.922 Y142.412 E.28941
G1 X106.745 Y142.056
G1 X113.583 Y135.218 E.29714
G1 X113.583 Y134.685
G1 X106.567 Y141.701 E.30486
G1 X106.389 Y141.345
G1 X113.583 Y134.152 E.31259
G1 X113.583 Y133.619
G1 X106.211 Y140.99 E.32031
G1 X106.034 Y140.634
G1 X113.583 Y133.085 E.32804
G1 X113.583 Y132.552
G1 X105.856 Y140.279 E.33576
G1 X105.678 Y139.923
G1 X113.583 Y132.019 E.34348
G1 X113.583 Y131.486
G1 X105.5 Y139.568 E.35121
G1 X105.323 Y139.212
G1 X113.583 Y130.952 E.35893
G1 X113.583 Y130.419
G1 X105.145 Y138.857 E.36666
G1 X104.967 Y138.501
G1 X113.583 Y129.886 E.37438
G1 X113.583 Y129.352
G1 X104.789 Y138.146 E.38211
G1 X104.612 Y137.79
G1 X113.583 Y128.819 E.38983
G1 X113.583 Y128.286
G1 X104.434 Y137.435 E.39755
G1 X104.256 Y137.079
G1 X113.583 Y127.753 E.40528
G1 X113.583 Y127.219
G1 X104.078 Y136.724 E.413
G1 X103.901 Y136.368
G1 X113.583 Y126.686 E.42073
G1 X113.583 Y126.153
G1 X103.723 Y136.013 E.42845
G1 X103.545 Y135.657
G1 X113.583 Y125.62 E.43617
G1 X113.583 Y125.086
G1 X103.417 Y135.252 E.44173
G1 X103.417 Y134.718
G1 X113.583 Y124.553 E.44173
G1 X113.583 Y124.02
G1 X103.417 Y134.185 E.44173
G1 X103.417 Y133.652
G1 X113.583 Y123.487 E.44173
G1 X113.583 Y122.953
G1 X103.417 Y133.119 E.44173
G1 X103.417 Y132.585
G1 X113.583 Y122.42 E.44173
G1 X113.583 Y121.887
G1 X103.417 Y132.052 E.44173
G1 X103.417 Y131.519
G1 X113.583 Y121.354 E.44173
G1 X113.583 Y120.82
G1 X103.417 Y130.986 E.44173
G1 X103.417 Y130.452
G1 X113.583 Y120.287 E.44173
G1 X113.583 Y119.754
G1 X103.417 Y129.919 E.44173
G1 X103.417 Y129.386
G1 X113.583 Y119.221 E.44173
G1 X113.583 Y118.687
G1 X103.417 Y128.853 E.44173
G1 X103.417 Y128.319
G1 X113.583 Y118.154 E.44173
G1 X113.583 Y117.621
G1 X103.417 Y127.786 E.44173
G1 X103.417 Y127.253
G1 X113.583 Y117.088 E.44173
G1 X113.583 Y116.554
G1 X103.417 Y126.72 E.44173
G1 X103.417 Y126.186
G1 X113.583 Y116.021 E.44173
M73 P97 R0
G1 X113.583 Y115.488
G1 X103.417 Y125.653 E.44173
G1 X103.417 Y125.12
G1 X113.583 Y114.955 E.44173
G1 X113.583 Y114.421
G1 X103.417 Y124.587 E.44173
G1 X103.417 Y124.053
G1 X113.583 Y113.888 E.44173
G1 X113.583 Y113.355
G1 X103.417 Y123.52 E.44173
G1 X103.417 Y122.987
G1 X113.583 Y112.822 E.44173
G1 X113.583 Y112.288
G1 X103.417 Y122.454 E.44173
G1 X103.417 Y121.92
G1 X113.583 Y111.755 E.44173
G1 X113.583 Y111.222
G1 X103.417 Y121.387 E.44173
G1 X103.417 Y120.854
G1 X113.583 Y110.688 E.44173
G1 X113.583 Y110.155
G1 X103.417 Y120.32 E.44173
G1 X103.417 Y119.787
G1 X113.583 Y109.622 E.44173
G1 X113.583 Y109.089
G1 X103.417 Y119.254 E.44173
G1 X103.417 Y118.721
G1 X113.583 Y108.555 E.44173
G1 X113.583 Y108.022
G1 X103.417 Y118.187 E.44173
G1 X103.417 Y117.654
G1 X113.583 Y107.489 E.44173
G1 X113.583 Y106.956
G1 X103.417 Y117.121 E.44173
G1 X103.417 Y116.588
G1 X113.583 Y106.422 E.44173
G1 X113.554 Y105.917
G1 X103.417 Y116.054 E.4405
G1 X103.417 Y115.521
G1 X113.021 Y105.917 E.41733
G1 X112.488 Y105.917
G1 X103.417 Y114.988 E.39416
G1 X103.417 Y114.455
G1 X111.955 Y105.917 E.37099
G1 X111.421 Y105.917
G1 X103.417 Y113.921 E.34781
G1 X103.417 Y113.388
G1 X110.888 Y105.917 E.32464
G1 X110.355 Y105.917
G1 X103.417 Y112.855 E.30147
G1 X103.417 Y112.322
G1 X109.822 Y105.917 E.2783
G1 X109.288 Y105.917
G1 X103.417 Y111.788 E.25512
G1 X103.417 Y111.255
G1 X108.755 Y105.917 E.23195
G1 X108.222 Y105.917
G1 X103.417 Y110.722 E.20878
G1 X103.417 Y110.189
G1 X107.689 Y105.917 E.18561
G1 X107.155 Y105.917
G1 X103.417 Y109.655 E.16243
G1 X103.417 Y109.122
G1 X106.622 Y105.917 E.13926
G1 X106.089 Y105.917
G1 X103.417 Y108.589 E.11609
G1 X103.417 Y108.056
G1 X105.556 Y105.917 E.09291
G1 X105.022 Y105.917
G1 X103.417 Y107.522 E.06974
G1 X103.417 Y106.989
G1 X104.489 Y105.917 E.04657
G1 X103.956 Y105.917
G1 X103.417 Y106.456 E.0234
; WIPE_START
M204 S6000
G1 X103.956 Y105.917 E-.28935
G1 X104.489 Y105.917 E-.20264
G1 X103.99 Y106.416 E-.26802
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X110.098 Y110.994 Z10.4 F42000
G1 X149.878 Y140.811 Z10.4
G1 Z10
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.109702
G1 F15000
M204 S6000
G1 X149.777 Y140.95 E.00093
; LINE_WIDTH: 0.152785
G1 X149.677 Y141.089 E.00154
; LINE_WIDTH: 0.195867
G1 X149.577 Y141.228 E.00214
; WIPE_START
G1 X149.677 Y141.089 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X150.944 Y138.678 Z10.4 F42000
G1 Z10
G1 E.8 F1800
; LINE_WIDTH: 0.109704
G1 F15000
M204 S6000
G1 X150.844 Y138.817 E.00093
; LINE_WIDTH: 0.15279
G1 X150.744 Y138.956 E.00154
; LINE_WIDTH: 0.195877
G1 X150.643 Y139.095 E.00214
; WIPE_START
G1 X150.744 Y138.956 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X152.011 Y136.545 Z10.4 F42000
G1 Z10
G1 E.8 F1800
; LINE_WIDTH: 0.109703
G1 F15000
M204 S6000
G1 X151.91 Y136.684 E.00093
; LINE_WIDTH: 0.152789
G1 X151.81 Y136.823 E.00154
; LINE_WIDTH: 0.195875
G1 X151.71 Y136.962 E.00214
; WIPE_START
G1 X151.81 Y136.823 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S10000
G1 X148.811 Y142.944 Z10.4 F42000
G1 Z10
G1 E.8 F1800
; LINE_WIDTH: 0.109704
G1 F15000
M204 S6000
G1 X148.711 Y143.083 E.00093
; LINE_WIDTH: 0.15279
G1 X148.611 Y143.222 E.00154
; LINE_WIDTH: 0.195877
G1 X148.51 Y143.361 E.00214
; close powerlost recovery
M1003 S0
; WIPE_START
G1 F15000
G1 X148.611 Y143.222 E-.76
; WIPE_END
G1 E-.04 F1800
M106 S0
M981 S0 P20000 ; close spaghetti detector
; FEATURE: Custom
; MACHINE_END_GCODE_START
; filament end gcode 

;===== date: 20231229 =====================
G392 S0 ;turn off nozzle clog detect

M400 ; wait for buffer to clear
G92 E0 ; zero the extruder
G1 E-0.8 F1800 ; retract
G1 Z10.5 F900 ; lower z a little
G1 X0 Y128 F18000 ; move to safe pos
G1 X-13.0 F3000 ; move to safe pos

M1002 judge_flag timelapse_record_flag
M622 J1
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M400 P100
M971 S11 C11 O0
M991 S0 P-1 ;end timelapse at safe pos
M623


M140 S0 ; turn off bed
M106 S0 ; turn off fan
M106 P2 S0 ; turn off remote part cooling fan
M106 P3 S0 ; turn off chamber cooling fan

;G1 X27 F15000 ; wipe

; pull back filament to AMS
M620 S255
G1 X267 F15000
T255
G1 X-28.5 F18000
G1 X-48.2 F3000
G1 X-28.5 F18000
G1 X-48.2 F3000
M621 S255

M104 S0 ; turn off hotend

M400 ; wait all motion done
M17 S
M17 Z0.4 ; lower z motor current to reduce impact if there is something in the bottom

    G1 Z110 F600
    G1 Z108

M400 P100
M17 R ; restore z current

G90
G1 X-48 Y180 F3600

M220 S100  ; Reset feedrate magnitude
M201.2 K1.0 ; Reset acc magnitude
M73.2   R1.0 ;Reset left time magnitude
M1002 set_gcode_claim_speed_level : 0

;=====printer finish  sound=========
M17
M400 S1
M1006 S1
M1006 A0 B20 L100 C37 D20 M40 E42 F20 N60
M1006 A0 B10 L100 C44 D10 M60 E44 F10 N60
M1006 A0 B10 L100 C46 D10 M80 E46 F10 N80
M1006 A44 B20 L100 C39 D20 M60 E48 F20 N60
M1006 A0 B10 L100 C44 D10 M60 E44 F10 N60
M1006 A0 B10 L100 C0 D10 M60 E0 F10 N60
M1006 A0 B10 L100 C39 D10 M60 E39 F10 N60
M1006 A0 B10 L100 C0 D10 M60 E0 F10 N60
M1006 A0 B10 L100 C44 D10 M60 E44 F10 N60
M1006 A0 B10 L100 C0 D10 M60 E0 F10 N60
M1006 A0 B10 L100 C39 D10 M60 E39 F10 N60
M1006 A0 B10 L100 C0 D10 M60 E0 F10 N60
M1006 A0 B10 L100 C48 D10 M60 E44 F10 N80
M1006 A0 B10 L100 C0 D10 M60 E0 F10  N80
M1006 A44 B20 L100 C49 D20 M80 E41 F20 N80
M1006 A0 B20 L100 C0 D20 M60 E0 F20 N80
M1006 A0 B20 L100 C37 D20 M30 E37 F20 N60
M1006 W
;=====printer finish  sound=========

;M17 X0.8 Y0.8 Z0.5 ; lower motor current to 45% power
M400
M18 X Y Z

M73 P100 R0
; EXECUTABLE_BLOCK_END

