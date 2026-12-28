	;frameset, palette, gfx, collision, hp, damage
	.BYTE $4B, $00, $00, $01, 1, 2 | object_megaman_damaged_and_weapon_damage_1

_objects_squidon_missile_ai:
	JSR _set_object_parameter
	LDY #$0E
	LDA aobject_toward, X
	CMP #$04
	BNE @on_left
	LDY #$02

@on_left:
	TYA
	STA aobject_toward, X
	JSR _set_object_toward
	LDA #$00
	JSR _squidon_missile_toward_frameset
	LDA #$2D
	STA airq_ycoord_speed_fraction_1, X

@loop_1:
	LDY #$06
	JSR _set_object_toward_speed_without_index_handle
	JSR _check_squidon_missile_damage
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_1
	LDA #$B4
	STA airq_ycoord_speed_fraction_1, X

@8_frames:
@loop_2:
	DEC airq_ycoord_speed_fraction_1, X
	BEQ @not_turn
	LDY #$06
	JSR _set_object_toward_speed_without_index_handle
	JSR _check_squidon_missile_damage
	LDA z:znmi_frame
	AND #%00000111
	BNE @8_frames
	JSR _run_objects_compare_distance_toward
	JSR _set_object_toward
	LDA #$00
	JSR _squidon_missile_toward_frameset
	JMP @loop_2

@not_turn:
@loop_3:
	LDY #$06
	JSR _set_object_toward_speed_without_index_handle
	JSR _check_squidon_missile_damage
	JMP @loop_3
