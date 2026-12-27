	;frameset, palette, gfx, collision, hp, damage
	.BYTE $78, $1B, $11, $05, 2, 3 | object_megaman_damaged_and_weapon_damage_1

_objects_curlinger_ai:
	JSR _set_object_parameter
	JSR _check_distance_and_set_face
	LDA #$00
	STA airq_ycoord_speed_fraction_1, X
	STA airq_ycoord_speed_1, X

@not_pow:
	LDA #$01
	JSR _check_specific_weapon_damage_killed
	JSR @regular
	LDA aobject_damege_by_weapon, X
	CMP #4 | object_megaman_damaged_and_weapon_damage_1
	BNE @not_pow
	LDA #$00
	STA aobject_damage_set, X
	JSR _check_distance_and_set_face
	LDA aobject_toward, X
	EOR #%00001000
	STA aobject_toward, X
	track_queue track_enemy_hit
	LDA #$00
	STA aobject_damege_by_weapon, X
	JMP @pow

@regular:
	LDA #$00
	STA z:zobject_xcoord_speed_low
	STA z:zobject_xcoord_speed_high
	LDA airq_ycoord_speed_2, X
	BNE @check_collision
	CLC
	LDA airq_ycoord_speed_fraction_1, X
	ADC #$04
	STA airq_ycoord_speed_fraction_1, X
	LDA airq_ycoord_speed_1, X
	ADC #$00
	STA airq_ycoord_speed_1, X
	BEQ @not_landing
	LDA airq_ycoord_speed_fraction_1, X
	AND #%10000000
	BEQ @not_landing
	STA airq_ycoord_speed_fraction_1, X

@not_landing:
	LDA aobject_toward, X
	CMP #$04
	BEQ @run_right
	LDA airq_ycoord_speed_fraction_1, X
	EOR #%11111111
	STA z:zobject_xcoord_speed_low
	LDA airq_ycoord_speed_1, X
	EOR #%11111111
	STA z:zobject_xcoord_speed_high
	INC z:zobject_xcoord_speed_low
	BNE @check_collision
	INC z:zobject_xcoord_speed_low
	BNE @check_collision

@run_right:
	LDA airq_ycoord_speed_fraction_1, X
	STA z:zobject_xcoord_speed_low
	LDA airq_ycoord_speed_1, X
	STA z:zobject_xcoord_speed_high

@check_collision:
	LDA #<@collision_offset_table
	STA z:z08
	LDA #>@collision_offset_table
	STA z:z09
	JSR _object_tsa_collision_with_2a_gravity
	LDA z:zoam_gfx_queue_index_ram
	BEQ @quit
	track_queue track_curlinger
	LDA aobject_toward, X
	CMP #$04
	BNE @not_run_right
	LDA #$0C
	STA aobject_toward, X
	BNE @quit

@not_run_right:
	LDA #$04
	STA aobject_toward, X

@quit:
	RTS

@pow:
@not_hit_block:
	JSR _set_object_killed
	JSR _check_object_hit
	BCC @not_hit

@got_hit:
	STY z:z0A
	CPX z:z0A
	BEQ @no_target
	LDA aobject_damage_set, Y
	CMP #$70
	BEQ @no_target
	LDA #$13
	STA aobject_damege_by_weapon, Y

@hit_block:
	LDA #$00
	STA aobject_damege_by_weapon, X
	track_queue track_enemy_hit
	callasmy asm_object_set, objects_enemies_killed
	JMP _run_objects_ai_done

@no_target:
	JSR _object_no_hit_object
	BCS @got_hit

@not_hit:
	LDY #$08
	JSR _set_object_toward_speed
	LDA #<@collision_offset_table
	STA z:z08
	LDA #>@collision_offset_table
	STA z:z09
	JSR _object_tsa_collision_with_2a_gravity
	LDA z:zoam_gfx_queue_index_ram
	BEQ @not_hit_block
	BNE @hit_block

@collision_offset_table:
	.BYTE +8,  +4, +8,  -4, -8,  +4, -8,  -4
	.BYTE -8, +11, +8, +11, -8, -11, -8, -11
