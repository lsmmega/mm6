	;frameset, palette, gfx, collision, hp, damage
	.BYTE $8C, $1D, $1C, $02, 5, 4 | object_megaman_damaged_and_weapon_damage_1

_objects_cannon_joe_left_ai:
	JSR _set_object_parameter
	LDA #$01
	STA airq_ycoord_speed_fraction_1, X
	LDA #$0C
	STA aobject_toward, X

_objects_cannon_joe_ai_common:
	LDA #$3C
	STA airq_ycoord_speed_fraction_1, X
	CLC
	LDA ablizzard_marine_ycoord_offset_collision + 1
	ADC aobject_ycoord_low, X
	STA aobject_ycoord_low, X

@mainloop:
	JSR _check_weapon_damage_killed
	JSR @run_collision
	DEC airq_ycoord_speed_fraction_1, X
	BNE @mainloop
	LDA aobject_ycoord_low, X
	STA airq_ycoord_speed_fraction_3, X
	SEC
	SBC #$10
	STA aobject_ycoord_low, X
	LDA #$80
	STA z:z00
	LDA #$2E
	STA z:z01
	JSR _check_distance
	LDA airq_ycoord_speed_fraction_3, X
	STA aobject_ycoord_low, X
	LDA z:zbankswitch_index
	BEQ @not_shoot
	JSR _check_object_face_to_megaman
	LDA z:zbankswitch_index
	CMP aobject_toward, X
	BEQ @same
	BNE @not_same

@not_shoot:
	LDX z:zcurrent_objects_index_handle
	LDA #$3C
	STA airq_ycoord_speed_fraction_1, X
	BNE @mainloop

@same:
	LDY #$8D
	JSR _frameset
	LDY #objects_bullet
	JSR _set_object
	BCS @exist
	LDY z:zcurrent_objects_index_handle
	LDA aobject_toward, Y
	STA aobject_toward, X
	LDA #$00
	STA airq_ycoord_speed_1, X
	LDA #$10
	JSR _run_trajectory_1
	LDA #$03
	STA airq_ycoord_speed_fraction_1, Y

@exist:
	LDX z:zcurrent_objects_index_handle

@loop_1:
	JSR _check_weapon_damage_killed
	JSR @run_collision
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_1
	LDY #$8C
	JSR _frameset
	JMP @not_shoot

@not_same:
	LDY #$8E
	JSR _frameset
	LDA #$08
	STA airq_ycoord_speed_fraction_1, X

@loop_2:
	JSR _check_weapon_damage_killed
	JSR @run_collision
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_2
	LDY #$8C
	JSR _frameset
	JSR _switch_toward
	LDA #$1E
	STA airq_ycoord_speed_fraction_1, X
	JMP @mainloop

@run_collision:
	LDA #$00
	STA z:zobject_xcoord_speed_high
	STA z:zobject_xcoord_speed_low
	STA z:zobject_ycoord_speed_low
	LDA #$01
	STA z:zobject_ycoord_speed_high
	LDA #<@collision_offset_table
	STA z:z08
	LDA #>@collision_offset_table
	STA z:z09
	JSR _object_tsa_collision_without_gravity
	RTS

@collision_offset_table:
	.BYTE +8,  +5, +8,  -5, -8,  +5, -8,  -5
	.BYTE -8, +15, +8, +15, -8, -15, +8, -15
