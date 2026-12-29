	;frameset, palette, gfx, collision, hp, damage
	.BYTE $65, $16, $0F, $07, 0, 2 | object_megaman_damaged_and_weapon_damage_1

_objects_cannopeller_bullet_ai:
	JSR _set_object_parameter
	LDA #$40
	STA z:z00
	LDA #$00
	STA z:z01
	JSR _check_distance
	LDA z:zbankswitch_index
	BNE @not_hit_block_horizontal
	LDA #$10
	STA airq_ycoord_speed_fraction_1, X

@loop_1:
	JSR _check_weapon_damage_killed
	LDY #$07
	LDA #<@collision_offset_table
	STA z:z08
	LDA #>@collision_offset_table
	STA z:z09
	JSR _set_object_toward_speed_without_gravity
	LDA z:zbankswitch_index
	AND #%00000001
	BNE @hit_block
	LDA z:zoam_gfx_queue_index_ram
	AND #%00000001
	BNE @hit_block
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_1

@not_hit_block_horizontal:
	LDA #$00
	STA airq_ycoord_speed_fraction_1, X
	STA airq_ycoord_speed_fraction_3, X
	STA airq_ycoord_speed_3, X
	LDA #$03
	STA airq_ycoord_speed_1, X

@loop_2:
	JSR _check_weapon_damage_killed
	LDY #$01
	JSR _object_horizontal_speed_down
	LDY #$00
	JSR _object_vertical_speed_up
	LDA #<@collision_offset_table
	STA z:z08
	LDA #>@collision_offset_table
	STA z:z09
	JSR _object_tsa_collision_without_gravity
	LDA z:zoam_gfx_queue_index_ram
	AND #%00000001
	BNE @hit_block
	LDA z:zbankswitch_index
	AND #%00000001
	BEQ @loop_2

@hit_block:
	track_queue track_enemy_hit
	callasmy asm_object_set, objects_explosion
	LDA #$42
	STA airq_ycoord_speed_fraction_2, X
	JMP _run_objects_ai_done

@collision_offset_table:
	.BYTE +8, +4, +8, -4, -8, +4, -8, -4
	.BYTE -8, +8, +8, +8, -8, -8, +8, -8
