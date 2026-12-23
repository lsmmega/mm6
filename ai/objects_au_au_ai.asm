	;frameset, palette, gfx, collision, hp, damage
	.BYTE $C4, $36, $2C, $20, 4, 3 | object_megaman_damaged_and_weapon_damage_1

_objects_au_au_ai:
	JSR _set_object_parameter
	JSR _check_distance_and_set_face

@mainloop:
	LDY #$C4
	JSR _frameset
	LDA #$3C
	STA airq_ycoord_speed_fraction_1, X

@loop_1:
	LDA #$01
	JSR _check_specific_weapon_damage_killed
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_1

@not_attack:
	JSR _check_distance_and_set_face
	LDA #$00
	STA z:z00
	LDA #$10
	STA z:z01
	JSR _check_distance
	LDA z:zbankswitch_index
	BNE @attack
	LDA #$01
	JSR _check_specific_weapon_damage_killed
	JMP @not_attack

@attack:
@had_set:
	LDA #$01
	JSR _check_specific_weapon_damage_killed
	LDY #$C5
	JSR _frameset
	LDY #$4E
	JSR _set_object
	BCS @had_set
	LDY z:zcurrent_objects_index_handle
	TYA
	STA airq_ycoord_speed_3, X
	LDA #$03
	JSR _run_trajectory_2
	LDA aobject_toward, Y
	STA aobject_toward, X
	JSR _set_object_toward
	LDX z:zcurrent_objects_index_handle
	LDA #$56
	STA airq_ycoord_speed_fraction_1, X

@loop_2:
	LDA #$01
	JSR _check_specific_weapon_damage_killed
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_2
	JMP @mainloop
