	;frameset, palette, gfx, collision, hp, damage
	.BYTE $63, $16, $0F, $05, 2, 4 | object_megaman_damaged_and_weapon_damage_1

_objects_cannopeller_ai:
	JSR _set_object_parameter
	LDA #$2D
	STA airq_ycoord_speed_fraction_1, X
	LDA #$10
	STA airq_ycoord_speed_fraction_3, X
	LDA #$00
	STA airq_ycoord_speed_1, X

@mainloop:
	JSR _check_distance_and_set_face
	JSR _check_weapon_damage_killed
	DEC airq_ycoord_speed_fraction_1, X
	BNE @not_shoot
	JMP @shoot

@not_shoot:
	LDA #$00
	STA z:zobject_xcoord_speed_high
	STA z:zobject_xcoord_speed_low
	STA z:zobject_ycoord_speed_low
	LDA airq_ycoord_speed_1, X
	AND #%00000011
	BEQ @not_moving
	CMP #$01
	BEQ @moving
	CMP #$03
	BEQ @not_moving
	JMP @start_moving

@not_moving:
	LDA airq_ycoord_speed_1, X
	ASL
	ROL
	AND #%00000001
	TAY
	LDA @ycoord_speed_table, Y
	STA z:zobject_ycoord_speed_high
	JSR _object_moving_without_reset_xycoord_speed_low
	DEC airq_ycoord_speed_fraction_3, X
	BNE @mainloop
	JSR _check_weapon_damage_killed
	INC airq_ycoord_speed_1, X
	LDA airq_ycoord_speed_1, X
	AND #%10000011
	STA airq_ycoord_speed_1, X
	AND #%00000011
	BEQ @init
	LDA #$00
	STA airq_ycoord_speed_fraction_3, X
	LDA #$01
	STA airq_ycoord_speed_3, X
	BNE @mainloop

@init:
	LDA #$10
	STA airq_ycoord_speed_fraction_3, X
	BNE @mainloop

@moving:
	JSR _check_weapon_damage_killed
	LDA airq_ycoord_speed_1, X
	ASL
	ROL
	AND #%00000001
	TAY
	LDA @toward_table, Y
	STA aobject_toward, X
	LDY #$00
	STY z:zobject_xcoord_speed_high
	STY z:zobject_xcoord_speed_low
	JSR _object_vertical_speed_down
	JSR _object_moving_without_reset_xycoord_speed_low
	LDA airq_ycoord_speed_fraction_3, X
	BNE @jmp_mainloop
	INC airq_ycoord_speed_1, X
	LDA airq_ycoord_speed_1, X
	EOR #%10000000
	STA airq_ycoord_speed_1, X
	LDA #$00
	STA airq_ycoord_speed_3, X

@jmp_mainloop:
	JMP @mainloop

@start_moving:
	JSR _check_weapon_damage_killed
	LDA #$00
	STA z:z00
	LDA airq_ycoord_speed_1, X
	ASL
	ROL z:z00
	LDY z:z00
	LDA @toward_table, Y
	STA aobject_toward, X
	LDY #$00
	STY z:zobject_xcoord_speed_high
	STY z:zobject_xcoord_speed_low
	JSR _object_vertical_speed_up
	JSR _object_moving_without_reset_xycoord_speed_low
	LDA airq_ycoord_speed_fraction_3, X
	BNE @jmp_mainloop
	INC airq_ycoord_speed_1, X
	LDA #$10
	STA airq_ycoord_speed_fraction_3, X
	JMP @mainloop

@shoot:
	JSR _check_weapon_damage_killed
	LDY #$64
	JSR _frameset
	LDY #objects_cannopeller_bullet
	JSR _set_object
	BCS @exist
	LDY z:zcurrent_objects_index_handle
	LDA aobject_toward, Y
	STA aobject_toward, X
	LSR
	LSR
	LSR
	STA aobject_toward, Y
	LDA #$0E
	JSR _run_trajectory_2

@exist:
	LDX z:zcurrent_objects_index_handle
	LDA #$03
	STA airq_ycoord_speed_fraction_1, X

@loop:
	JSR _check_weapon_damage_killed
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop
	LDY #$63
	JSR _frameset
	LDA #$2D
	STA airq_ycoord_speed_fraction_1, X
	JMP @not_shoot

@toward_table:
	.BYTE $00, $08

@ycoord_speed_table:
	.BYTE -1, +1

;unknown
	.BYTE $08, $04, $08, $FC, $F8, $04, $F8, $FC
	.BYTE $08, $08, $08, $08, $F8, $F8, $F8, $F8
