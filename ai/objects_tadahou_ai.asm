	;frameset, palette, gfx, collision, hp, damage
	.BYTE $07, $E6, $2E, $23, 2, 3 | object_megaman_damaged_and_weapon_damage_1

_objects_tadahou_ai:
	JSR _set_object_parameter
	LDA z:zcurrent_stage
	CMP #stage_plantman
	BEQ @is_plant
	LDA #$7D
	JSR _load_palette

@is_plant:
	LDA #$00
	STA airq_ycoord_speed_3, X

@mainloop:
	JSR _check_distance_and_set_face
	LDA #<@probability_table
	STA z:z08
	LDA #>@probability_table
	STA z:z09
	JSR _probability
	LDA @not_landing_1_timer_table, Y
	STA airq_ycoord_speed_fraction_1, X

@loop_2:
	JSR _check_weapon_damage_killed
	JSR @check_collision
	LDA airq_ycoord_speed_3, X
	BNE @not_landing_1
	LDA z:zbankswitch_index
	AND #%00000001
	BEQ @not_landing_1
	LDA airq_ycoord_speed_2, X
	BMI @not_landing_1
	JSR @landing

@loop_1:
	JSR _check_weapon_damage_killed
	DEC airq_ycoord_speed_fraction_1, X
	BEQ @not_landing_1_timer_done
	DEC airq_ycoord_speed_1, X
	BNE @loop_1
	LDY #$07
	JSR _frameset

@not_landing_1:
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_2
	LDY #$09
	JSR _frameset
	JMP @continue_1

@not_landing_1_timer_done:
	LDY #$0A
	JSR _frameset

@continue_1:
	JSR _check_weapon_damage_killed
	LDY #objects_tadahou_bullet
	JSR _set_object
	BCS @exist_1
	LDY z:zcurrent_objects_index_handle
	LDA #$15
	JSR _run_trajectory_1
	TXA
	STA airq_ycoord_speed_fraction_1, Y
	LDA aobject_toward, Y
	STA aobject_toward, X
	LDX z:zcurrent_objects_index_handle
	LDA #$05
	STA airq_ycoord_speed_fraction_3, X

@set:
	JSR _check_weapon_damage_killed
	LDA airq_ycoord_speed_fraction_3, X
	BEQ @continue_2
	DEC airq_ycoord_speed_fraction_3, X
	BNE @continue_2

@exist_1:
	LDX z:zcurrent_objects_index_handle
	LDY #$07
	JSR _frameset

@continue_2:
	JSR @check_collision
	LDA airq_ycoord_speed_3, X
	BNE @not_landing_2
	LDA z:zbankswitch_index
	AND #%00000001
	BEQ @not_landing_2
	JSR @landing

@loop_3:
	JSR _check_weapon_damage_killed
	DEC airq_ycoord_speed_1, X
	BNE @loop_3
	LDY #$07
	JSR _frameset

@not_landing_2:
	LDA airq_ycoord_speed_fraction_1, X
	TAY
	LDA aobject_id, Y
	BNE @set
	JMP @mainloop

@landing:
	LDA z:zbankswitch_index
	CMP #$11
	BNE @init
	LDA #$FB
	STA airq_ycoord_speed_2, X
	LDA #$00
	STA airq_ycoord_speed_fraction_2, X
	LDY #objects_spring
	JSR _set_object
	BCS @exist_2
	LDY z:zcurrent_objects_index_handle
	LDA aobject_xcoord_low, Y
	AND #%11110000
	STA aobject_xcoord_low, X
	LDA aobject_xcoord_high, Y
	STA aobject_xcoord_high, X
	LDA aobject_ycoord_low, Y
	CLC
	ADC #$0F
	STA aobject_ycoord_low, X
	LDY #objects_spring
	JSR _set_object
	BCS @exist_2
	LDY z:zcurrent_objects_index_handle
	LDA aobject_xcoord_low, Y
	AND #%11110000
	CLC
	ADC #$10
	STA aobject_xcoord_low, X
	LDA aobject_xcoord_high, Y
	STA aobject_xcoord_high, X
	LDA aobject_ycoord_low, Y
	CLC
	ADC #$0F
	STA aobject_ycoord_low, X
	LDX z:zcurrent_objects_index_handle
	JMP @exist_2

@init:
	LDA #$01
	STA airq_ycoord_speed_3, X

@exist_2:
	LDX z:zcurrent_objects_index_handle
	LDY #$08
	JSR _frameset
	LDA #$08
	STA airq_ycoord_speed_1, X
	RTS

@check_collision:
	LDA #<@collision_offset_table
	STA z:z08
	LDA #>@collision_offset_table
	STA z:z09
	LDA #$00
	STA z:zobject_xcoord_speed_high
	STA z:zobject_xcoord_speed_low
	JSR _object_tsa_collision_with_2a_gravity
	RTS

@probability_table:
	.BYTE $7F, $80

@not_landing_1_timer_table:
	.BYTE $1E, $2D

@collision_offset_table:
	.BYTE +10,  +4, +10,  -4, -10,  +4, -10,  -4
	.BYTE +10, +15, -10, +15, +10, -15, -10, -15
