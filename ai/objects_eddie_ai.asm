	;frameset, palette, gfx, collision, hp, damage
	.BYTE $5F, $14, $0E, $01, 3, 0 | object_megaman_none_and_weapon_hit

_objects_eddie_ai:
	JSR _set_object_parameter
	JSR _check_distance_and_set_face

@not_arrived:
	JSR _set_object_killed
	LDY #$04
	JSR _set_object_toward_speed
	LDA #<@collision_offset_table
	STA z:z08
	LDA #>@collision_offset_table
	STA z:z09
	JSR _object_tsa_collision_with_2a_gravity
	LDA z:zbankswitch_index
	AND #%00000001
	BEQ @not_arrived
	LDY aobject_toward, X
	LDA @toward_table, Y
	STA z:z00
	LDA #$00
	STA z:zbankswitch_index
	STA z:z01
	JSR _tsa
	LDA z:zbankswitch_index
	AND #%00000001
	BEQ @not_hit
	LDA #$FD
	STA airq_ycoord_speed_2, X

@not_hit:
	LDA #$22
	STA z:z00
	LDA #$00
	STA z:z01
	JSR _check_distance
	LDA z:zbankswitch_index
	BEQ @not_arrived
	LDY #$60
	JSR _frameset
	LDA #$30
	STA airq_ycoord_speed_fraction_1, X

@loop_1:
	JSR _set_object_killed
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_1
	LDA #<@probability_table
	STA z:z08
	LDA #>@probability_table
	STA z:z09
	JSR _probability
	LDA @item_drop_table, Y
	TAY
	JSR _set_object
	LDA #$FD
	STA airq_ycoord_speed_2, X
	LDY z:zcurrent_objects_index_handle
	TXA
	STA airq_ycoord_speed_1, Y
	LDA #$03
	JSR _run_trajectory_with_objects
	LDA aobject_toward, Y
	STA aobject_toward, X
	LDY #$04
	JSR _set_object_toward_speed
	LDA z:zobject_xcoord_speed_high
	STA airq_ycoord_speed_3, X
	LDX z:zcurrent_objects_index_handle
	LDA #$10
	STA airq_ycoord_speed_fraction_1, X

@loop_2:
	JSR _set_object_killed
	JSR @set_item_got
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_2
	LDY #$62
	JSR _frameset
	LDA #$84
	STA airq_ycoord_speed_fraction_1, X

@loop_3:
	JSR _set_object_killed
	JSR @set_item_got
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_3
	LDY #$61
	JSR _frameset
	LDA #$00
	STA aobject_toward, X
	LDA #$06
	STA airq_ycoord_speed_fraction_1, X

@loop_4:
	JSR _set_object_killed
	JSR @set_item_got
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_4
	track_queue track_teleport_in

@not_oob:
	JSR _read_next_data_objects_ai
	JSR @set_item_got
	LDY #$08
	JSR _set_object_toward_speed_without_index_handle
	LDA aobject_ycoord_high, X
	BEQ @not_oob
	LDA #objects_invisible
	STA aobject_flag, X

@not_got:
	JSR _read_next_data_objects_ai
	LDY airq_ycoord_speed_1, X
	LDA #$FF
	STA airq_ycoord_speed_fraction_1, Y
	LDA aobject_id, Y
	BNE @not_got
	JSR _set_item_got
	JMP _run_objects_ai_hidden

@set_item_got:
	LDY airq_ycoord_speed_1, X
	LDA aobject_id, Y
	BNE @quit
	JSR _set_item_got

@quit:
	RTS

@toward_table:
	.BYTE $10, $F0

@collision_offset_table:
	.BYTE +9,  +3, +9,  -3, -9,  +3, -9,  -3
	.BYTE -5, +11, +5, +11, -5, -10, +5, -10

@probability_table:
	.BYTE $40, $40, $40, $3F

@item_drop_table:
	.BYTE objects_large_life_capsule
	.BYTE objects_large_weapon_capsule
	.BYTE objects_1up
	.BYTE objects_e_tank
