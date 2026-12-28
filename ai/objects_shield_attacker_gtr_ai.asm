	;frameset, palette, gfx, collision, hp, damage
	.BYTE $4C, $0F, $09, $0A, 3, 4 | object_megaman_damaged_and_weapon_shield

_objects_shield_attacker_gtr_ai:
	JSR _set_object_parameter
	LDA z:zcurrent_stage
	BEQ @is_blizzard
	CMP #stage_wily2
	BNE @not_wily_2

@is_blizzard:
	LDA #$D3
	JSR _load_palette

@not_wily_2:
	JSR _check_distance_and_set_face

@mainloop:
	LDA #$40
	STA airq_ycoord_speed_fraction_1, X

@loop_1:
	JSR _check_weapon_damage_killed
	LDA #<@toward_speed_table
	STA z:z08
	LDA #>@toward_speed_table
	STA z:z09
	LDY #$00
	JSR _set_object_toward_speed
	JSR _object_tsa_collision_without_gravity
	LDA z:zoam_gfx_queue_index_ram
	BNE @hit_block
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_1

@hit_block:
	JSR _check_weapon_damage_killed
	LDY #$4D
	JSR _frameset
	LDA #$14
	STA airq_ycoord_speed_fraction_1, X

@loop_2:
	JSR _check_weapon_damage_killed
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_2
	LDY #$4C
	JSR _frameset
	JSR _switch_toward
	JMP @mainloop

@toward_speed_table:
	.BYTE +10, +10, +10, -10, -10, +10, -10, -10
	.BYTE +10, +10, +10, +10, -10, -10, -10, -10
