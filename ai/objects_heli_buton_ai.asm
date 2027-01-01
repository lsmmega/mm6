	;frameset, palette, gfx, collision, hp, damage
	.BYTE $1A, $4F, $34, $2A, 1, 0 | object_megaman_none_and_weapon_hit

_objects_heli_buton_ai:
	JSR _set_object_parameter
	LDA #$01
	STA aobject_flag, X
	LDA #$1E
	STA airq_ycoord_speed_fraction_1, X

@loop_1:
	JSR _set_object_killed
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_1
	LDA #3 | object_megaman_damaged_and_weapon_damage_1
	STA aobject_damage_set, X
	LDA #$04
	STA airq_ycoord_speed_fraction_1, X

@loop_2:
	JSR _set_object_killed
	JSR _set_object_killed
	JSR _set_object_killed
	JSR _set_object_killed
	LDY #objects_leaf
	JSR _set_object
	BCS @exist
	LDY z:zcurrent_objects_index_handle
	LDA airq_ycoord_speed_fraction_1, Y
	TAY
	LDA @leaf_trajectory_index, Y
	LDY z:zcurrent_objects_index_handle
	JSR _run_trajectory_with_objects

@exist:
	LDX z:zcurrent_objects_index_handle
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_2
	track_queue track_heli_buton_appear
	LDA #$00
	STA aobject_flag, X
	JSR _check_distance_and_set_face
	LDA #$08
	STA aobject_toward, X
	LDY #$1B
	JSR _frameset
	LDA #$10
	STA airq_ycoord_speed_fraction_1, X

@loop_3:
	JSR _check_weapon_damage_killed
	LDY #$00
	JSR _set_object_toward_speed_without_index_handle
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_3
	LDY #$1C
	JSR _frameset
	track_queue track_heli_buton
	LDY #$00
	JSR _set_objects_compare_distance_toward
	LDA z:zbankswitch_index
	STA aobject_toward, X
	JSR @switch_toward
	STA airq_ycoord_speed_3, X
	LDA #$0A
	STA airq_ycoord_speed_fraction_1, X
	LDA #$00
	STA airq_ycoord_speed_fraction_3, X

@loop_4:
	JSR _check_weapon_damage_killed
	LDY airq_ycoord_speed_fraction_3, X
	LDA @toward_speed_table, Y
	TAY
	JSR _set_object_toward_speed_without_index_handle
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_4
	JSR _check_weapon_damage_killed
	LDA #$0A
	STA airq_ycoord_speed_fraction_1, X
	LDA #$00
	STA airq_ycoord_speed_fraction_3, X
	JSR _run_objects_compare_distance_toward
	JSR @switch_toward
	LDA aobject_toward, X
	CMP airq_ycoord_speed_3, X
	BEQ @loop_4
	INC airq_ycoord_speed_fraction_3, X
	BNE @loop_4

@switch_toward:
	track_queue track_heli_buton
	LDA aobject_toward, X
	BEQ @skip
	CMP #$08
	BEQ @skip
	TAY
	LDA @toward_to_flags, Y
	STA aobject_flag, X

@skip:
	RTS

@leaf_trajectory_index:
	.BYTE $00, $16, $17, $18, $19

@toward_speed_table:
	.BYTE $09, $01

@toward_to_flags:
	.BYTE objects_horizontal_regular
	.BYTE objects_horizontal_reverse
	.BYTE objects_horizontal_reverse
	.BYTE objects_horizontal_reverse
	.BYTE objects_horizontal_reverse
	.BYTE objects_horizontal_reverse
	.BYTE objects_horizontal_reverse
	.BYTE objects_horizontal_reverse
	.BYTE objects_horizontal_reverse
	.BYTE objects_horizontal_regular
	.BYTE objects_horizontal_regular
	.BYTE objects_horizontal_regular
	.BYTE objects_horizontal_regular
	.BYTE objects_horizontal_regular
	.BYTE objects_horizontal_regular
	.BYTE objects_horizontal_regular

;unknown
	.BYTE $00, $00
