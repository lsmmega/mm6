	;frameset, palette, gfx, collision, hp, damage
	.BYTE $7E, $29, $13, $05, 2, 3 | object_megaman_damaged_and_weapon_damage_1

_objects_twin_roader_ai:
	JSR _set_object_parameter
	LDA z:zcurrent_stage
	CMP #stage_windman
	BEQ @is_wind
	CMP #stage_knightman
	BNE @not_knight
	LDA #$7E
	JSR _load_palette
	JMP @continue

@not_knight:
	LDA #$E1
	JSR _load_palette

@is_wind:
@continue:
	JSR _check_distance_and_set_face
	LDA aobject_toward, X
	STA airq_ycoord_speed_fraction_3, X

@run:
	LDA #$80
	STA airq_ycoord_speed_fraction_1, X
	LDA #$00
	STA airq_ycoord_speed_1, X

@not_dropping_1:
	JSR _check_weapon_damage_killed
	JSR _check_object_face_to_megaman
	LDA z:zbankswitch_index
	CMP airq_ycoord_speed_fraction_3, X
	BNE @turn
	LDY #$00
	LDA #$00
	JSR _object_horizontal_speed_up
	LDA #<@collision_offset_table
	STA z:z08
	LDA #>@collision_offset_table
	STA z:z09
	JSR _object_tsa_collision_with_2a_gravity
	LDA z:zoam_gfx_queue_index_ram
	BEQ @not_hit_block
	JMP @hit_block

@not_hit_block:
	LDA airq_ycoord_speed_2, X
	BEQ @not_dropping_1

@is_dropping:
	JSR _check_weapon_damage_killed
	LDA #$00
	STA z:zobject_xcoord_speed_high
	STA z:zobject_xcoord_speed_low
	LDA #<@collision_offset_table
	STA z:z08
	LDA #>@collision_offset_table
	STA z:z09
	JSR _object_tsa_collision_with_2a_gravity
	LDA airq_ycoord_speed_2, X
	BNE @is_dropping
	LDA #$0C
	STA airq_ycoord_speed_fraction_1, X
	LDA #$01
	STA airq_ycoord_speed_1, X

@pause:
	JSR _check_weapon_damage_killed
	DEC airq_ycoord_speed_1, X
	BNE @not_dropping_2
	LDA airq_ycoord_speed_fraction_1, X
	AND #%00000001
	TAY
	LDA @ycoord_speed_low_table, Y
	CLC
	ADC aobject_ycoord_low, X
	STA aobject_ycoord_low, X
	LDA #$03
	STA airq_ycoord_speed_1, X

@not_dropping_2:
	DEC airq_ycoord_speed_fraction_1, X
	BNE @pause
	BEQ @run

@turn:
	STA airq_ycoord_speed_fraction_3, X
	LDA #$1E
	STA airq_ycoord_speed_3, X

@loop_1:
	JSR _check_weapon_damage_killed
	LDY #$00
	LDA #$00
	JSR _object_horizontal_speed_up
	LDA #<@collision_offset_table
	STA z:z08
	LDA #>@collision_offset_table
	STA z:z09
	JSR _object_tsa_collision_with_2a_gravity
	LDA airq_ycoord_speed_2, X
	BNE @is_dropping
	LDA z:zoam_gfx_queue_index_ram
	BNE @hit_block
	DEC airq_ycoord_speed_3, X
	BNE @loop_1

@hit_block:
	LDA aobject_toward, X
	EOR #%00001000
	STA aobject_toward, X
	LDA #$18
	STA airq_ycoord_speed_3, X
	LDY #$7F
	JSR _frameset

@loop_2:
	JSR _check_weapon_damage_killed
	DEC airq_ycoord_speed_3, X
	BNE @loop_2
	LDY #$7E
	JSR _frameset
	JSR _set_object_toward
	JMP @not_hit_block

@collision_offset_table:
	.BYTE +8,  +4, +8,  -4, -8, +4, -8, -4 
	.BYTE -8, +10, +8, +10, -8, -8, +8, -8

@ycoord_speed_low_table:
	.BYTE +2, -2
