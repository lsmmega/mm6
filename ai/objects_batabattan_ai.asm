	;frameset, palette, gfx, collision, hp, damage
	.BYTE $17, $4E, $33, $28, 0, 3 | object_megaman_damaged_and_weapon_damage_1

_objects_batabattan_ai:
	JSR _set_object_parameter
	JSR _check_distance_and_set_face

@mainloop:
	LDY #$17
	JSR _frameset
	LDA #$28
	STA aobject_collision_index, X
	LDA #<@probability_table
	STA z:z08
	LDA #>@probability_table
	STA z:z09
	JSR _probability
	LDA @timer_table, Y
	STA airq_ycoord_speed_fraction_1, X

@loop:
	JSR _check_weapon_damage_killed
	LDA #<@collision_offset_table
	STA z:z08
	LDA #>@collision_offset_table
	STA z:z09
	LDA #$00
	STA z:zobject_xcoord_speed_high
	STA z:zobject_xcoord_speed_low
	JSR _object_tsa_collision_with_2a_gravity
	LDA #$00
	STA z:z00
	STA z:z01
	STA z:zbankswitch_index
	JSR _tsa
	JSR @switch_toward
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop
	JSR _check_distance_and_set_face
	LDA #$BD
	STA airq_ycoord_speed_fraction_2, X
	LDA #$FC
	STA airq_ycoord_speed_2, X
	LDY #$18
	JSR _frameset
	track_queue track_spring
	LDA #$29
	STA aobject_collision_index, X

@jumping_loop:
	JSR _check_weapon_damage_killed
	LDA #<@collision_offset_table
	STA z:z08
	LDA #>@collision_offset_table
	STA z:z09
	LDA aobject_toward, X
	LSR
	LSR
	LSR
	TAY
	LDA @toward_speed_low_table, Y
	STA z:zobject_xcoord_speed_low
	LDA @toward_speed_high_table, Y
	STA z:zobject_xcoord_speed_high
	JSR _object_tsa_collision_with_2a_gravity
	JSR @switch_toward
	LDA airq_ycoord_speed_2, X
	LDA z:zbankswitch_index
	AND #%00000001
	BEQ @jumping
	LDA airq_ycoord_speed_fraction_2, X
	AND #%00000001
	BNE @jumping
	track_queue track_batabattan_landing
	JMP @mainloop

@jumping:
	LDA z:zoam_gfx_queue_index_ram
	AND #%00000001
	BEQ @jumping_loop
	JSR _switch_toward
	JMP @jumping_loop

@probability_table:
	.BYTE $80, $60, $1F

@timer_table:
	.BYTE $1E, $2D, $3C

@toward_speed_low_table:
	.BYTE $BD, $43

@toward_speed_high_table:
	.BYTE +1, -2

@collision_offset_table:
	.BYTE +10, +3, +10, -3, -10, +3, -10, -3
	.BYTE  -8, +7,  +8, +7,  -8, -7,  +8, -7

@switch_toward:
	LDA z:zbankswitch_index
	CMP #$06
	BEQ @background
	CMP #$07
	BNE @foreground

@background:
	LDA aobject_flag, X
	ORA #objects_background
	STA aobject_flag, X
	RTS

@foreground:
	LDA aobject_flag, X
	AND #~objects_background
	STA aobject_flag, X
	RTS
