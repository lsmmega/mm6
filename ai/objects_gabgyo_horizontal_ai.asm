	;frameset, palette, gfx, collision, hp, damage
	.BYTE $56, $D8, $53, $63, 0, 3 | object_megaman_damaged_and_weapon_damage_1

_objects_gabgyo_horizontal_ai:
	JSR _set_object_parameter
	JSR _check_distance_and_set_face
	LDA #$3C
	STA airq_ycoord_speed_fraction_1, X

@loop:
	JSR _check_weapon_damage_killed
	LDY #$06
	JSR _set_object_toward_speed_without_index_handle
	LDA aobject_toward, X
	LSR
	LSR
	LSR
	TAY
	LDA @tsa_collision_offset_table, Y
	STA z:z00
	LDA #$00
	STA z:z01
	STA z:zbankswitch_index
	JSR _tsa
	LDA z:zbankswitch_index
	AND #%00000001
	BNE @hit_block
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop

@hit_block:
	JSR _check_weapon_damage_killed
	LDA #$3C
	STA airq_ycoord_speed_fraction_1, X
	JSR _switch_toward
	JMP @loop

@tsa_collision_offset_table:
	.BYTE +8, -8
