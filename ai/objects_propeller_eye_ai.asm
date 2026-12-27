	;frameset, palette, gfx, collision, hp, damage
	.BYTE $88, $26, $19, $0D, 2, 3 | object_megaman_damaged_and_weapon_shield

_objects_propeller_eye_ai:
	JSR _set_object_parameter
	LDA z:zcurrent_stage
	CMP #stage_plantman
	BEQ @is_plant
	LDA #$36
	JSR _load_palette

@is_plant:
	LDY #objects_propeller_eye_propeller
	JSR _set_object
	BCS @exist
	LDA z:zcurrent_objects_index_handle
	STA airq_ycoord_speed_1,X
	LDX z:zcurrent_objects_index_handle

@mainloop:
	LDA #$0D
	STA aobject_collision_index,X
	LDA #3 | object_megaman_damaged_and_weapon_recoiled
	STA aobject_damage_set,X
	LDY #$88
	JSR _frameset
	LDA #$5A
	STA airq_ycoord_speed_fraction_1,X

@shield_loop:
	JSR _set_object_shield
	DEC airq_ycoord_speed_fraction_1,X
	BNE @shield_loop
	LDY #$87
	JSR _frameset
	LDA #$0E
	STA aobject_collision_index,X
	LDA #3 | object_megaman_damaged_and_weapon_damage_1
	STA aobject_damage_set,X
	LDA #$28
	STA airq_ycoord_speed_fraction_1,X

@open_loop:
	JSR _check_weapon_damage_killed
	DEC airq_ycoord_speed_fraction_1,X
	BNE @open_loop
	LDY #$00
	JSR _set_objects_compare_distance_toward
	LDA z:zbankswitch_index
	STA aobject_toward,X
	LDA #$23
	STA airq_ycoord_speed_fraction_1,X

@move_loop:
	JSR _check_weapon_damage_killed
	LDY #$06
	JSR _set_object_toward_speed_without_index_handle
	DEC airq_ycoord_speed_fraction_1,X
	BNE @move_loop
	JMP @mainloop

@exist:
	JMP _run_objects_ai_hidden
