	;frameset, palette, gfx, collision, hp, damage
	.BYTE $BC, $2D, $27, $10, 5, 4 | object_megaman_damaged_and_weapon_damage_1

_objects_pandeeta_ai:
	JSR _set_object_parameter
	JSR _check_distance_and_set_face
	LDA #$01
	STA airq_ycoord_speed_fraction_1, X

@mainloop:
	JSR _check_weapon_damage_killed
	LDA aobject_ycoord_low, X
	STA airq_ycoord_speed_fraction_3, X
	CLC
	ADC #$0C
	STA aobject_ycoord_low, X
	LDA #$00
	STA z:z00
	LDA #$34
	STA z:z01
	JSR _check_distance
	LDA airq_ycoord_speed_fraction_3, X
	STA aobject_ycoord_low, X
	LDA z:zbankswitch_index
	BEQ @mainloop

@loop_1:
	JSR _check_weapon_damage_killed
	JSR _check_distance_and_set_face
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_1
	LDY #objects_pandeeta_bullet_horizontal
	JSR _set_object
	BCS @exist
	LDY z:zcurrent_objects_index_handle
	LDA aobject_toward, Y
	STA aobject_toward, X
	LDA #$0B
	JSR _run_trajectory_1

@exist:
	LDX z:zcurrent_objects_index_handle
	LDY #$BD
	JSR _frameset
	LDA #$3C
	STA airq_ycoord_speed_fraction_1, X

@loop_2:
	JSR _check_weapon_damage_killed
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_2
	LDY #$BC
	JSR _frameset
	LDA #$1E
	STA airq_ycoord_speed_fraction_1, X
	BNE @mainloop
