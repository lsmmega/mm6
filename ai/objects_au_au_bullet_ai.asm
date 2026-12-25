	;frameset, palette, gfx, collision, hp, damage
	.BYTE $C6, $36, $2C, $21, 2, 2 | object_megaman_damaged_and_weapon_penetrate

_objects_au_au_bullet_ai:
	JSR _set_object_parameter
	LDA #$3A
	STA airq_ycoord_speed_fraction_1, X

@loop_1:
	JSR _set_object_killed
	LDY airq_ycoord_speed_3, X
	LDA aobject_hp, Y
	BMI @killed
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_1
	LDA aobject_toward, X
	LSR
	LSR
	LSR
	TAY
	LDA @xcoord_low_offset_table, Y
	CLC
	ADC aobject_xcoord_low, X
	STA aobject_xcoord_low, X
	LDA aobject_xcoord_high, X
	ADC @xcoord_high_offset_table, Y
	STA aobject_xcoord_high, X
	SEC
	LDA aobject_ycoord_low, X
	SBC #$1C
	STA aobject_ycoord_low, X
	LDY #$C7
	JSR _frameset
	LDA #$0E
	STA airq_ycoord_speed_fraction_1, X

@loop_2:
	JSR _set_object_killed
	LDY airq_ycoord_speed_3, X
	LDA aobject_hp, Y
	BMI @killed
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_2
	JSR _run_objects_compare_distance_toward
	track_queue track_enemy_bullet

@loop_3:
	JSR _set_object_killed
	LDY #$08
	JSR _set_object_toward_speed_without_index_handle
	JMP @loop_3

@killed:
	JMP _run_objects_ai_hidden

@xcoord_low_offset_table:
	.BYTE +8, -8

@xcoord_high_offset_table:
	.BYTE +0, -1
