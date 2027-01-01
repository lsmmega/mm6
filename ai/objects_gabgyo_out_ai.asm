	;frameset, palette, gfx, collision, hp, damage
	.BYTE $0F, $4E, $30, $27, 0, 3 | object_megaman_damaged_and_weapon_damage_1

_objects_gabgyo_out_ai:
	JSR _set_object_parameter
	LDA z:zcurrent_stage
	CMP #stage_plantman
	BEQ @is_plant
	LDA #$E2
	JSR _load_palette

@is_plant:
	track_queue track_jump_into_water
	LDY #objects_yamato_gabgyo_water
	JSR _set_object
	BCS @exist_1
	LDY z:zcurrent_objects_index_handle
	LDA #$03
	JSR _run_trajectory_with_objects

@exist_1:
	LDX z:zcurrent_objects_index_handle
	LDA aobject_ycoord_low, X
	STA airq_ycoord_speed_fraction_1, X
	LDA #$00
	STA aobject_toward, X
	LDA aobject_ycoord_low, X
	SEC
	LDA aobject_ycoord_low
	SBC #$20
	STA z:z00
	LDA aobject_ycoord_low, X
	SEC
	SBC z:z00
	LSR
	LSR
	LSR
	LSR
	TAY
	LDA @ycoord_speed_fraction_table, Y
	STA airq_ycoord_speed_fraction_3, X
	LDA @ycoord_speed_table, Y
	STA airq_ycoord_speed_3, X
	LDA #$08
	STA aobject_toward, X

@out:
	JSR _check_weapon_damage_killed
	LDY #$03
	JSR _object_vertical_speed_up
	LDA #$00
	STA z:zobject_xcoord_speed_high
	STA z:zobject_xcoord_speed_low
	JSR _object_moving_without_reset_xycoord_speed_low
	LDA airq_ycoord_speed_3, X
	BMI @not_top
	LDA #objects_vertical_reverse
	STA aobject_flag, X

@not_top:
	LDA airq_ycoord_speed_fraction_1, X
	CMP aobject_ycoord_low, X
	BCS @out
	LDA airq_ycoord_speed_fraction_1, X
	STA aobject_ycoord_low, X
	track_queue track_jump_into_water
	LDY #objects_yamato_gabgyo_water
	JSR _set_object
	BCS @exist_2
	LDY z:zcurrent_objects_index_handle
	LDA #$03
	JSR _run_trajectory_with_objects

@exist_2:
	JMP _run_objects_ai_hidden

;unknown
	.BYTE $10, $06, $10, $FA, $F0, $06, $F0, $FA
	.BYTE $01, $01, $01, $01, $01, $01, $01, $01

@ycoord_speed_fraction_table:
	.BYTE $B4, $BE, $00, $64, $D8, $5A, $E4, $79
	.BYTE $15, $B4, $5A, $00, $00, $00, $00, $00

@ycoord_speed_table:
	.BYTE -3, -4, -4, -5, -6, -6, -7, -7
	.BYTE -7, -8, -8, -8, -8, -8, -8, -8
