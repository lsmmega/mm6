	;frameset, palette, gfx, collision, hp, damage
	.BYTE $44, $0E, $08, $02, 15, 4 | object_megaman_damaged_and_weapon_damage_1

_objects_squidon_ai:
	JSR _set_object_parameter
	JSR _check_object_face_to_megaman
	LDA z:zbankswitch_index
	STA aobject_toward, X
	JSR _set_object_toward
	LDA #$3C
	STA airq_ycoord_speed_fraction_2, X
	LDA #$00
	STA airq_ycoord_speed_1, X

@mainloop:
	LDA #$3C
	STA airq_ycoord_speed_fraction_1, X

@set_cooldown_done:
@squidon_missile_cooldown:
	JSR _check_weapon_damage_explosion
	DEC airq_ycoord_speed_fraction_2, X
	BNE @squidon_ice_cooldown
	LDX z:zcurrent_objects_index_handle
	LDY #$45
	JSR _frameset
	LDA #$18
	JSR @timer
	LDY #$44
	JSR _frameset
	LDY #objects_squidon_ice
	JSR _set_object
	BCS @exist_1
	LDY z:zcurrent_objects_index_handle
	LDA aobject_toward, Y
	STA aobject_toward, X
	LDA #$02
	JSR _run_trajectory_1
	LDX z:zcurrent_objects_index_handle

@exist_1:
	LDA #$3C
	STA airq_ycoord_speed_fraction_2, X
	BNE @set_cooldown_done

@squidon_ice_cooldown:
	DEC airq_ycoord_speed_fraction_1, X
	BNE @squidon_missile_cooldown
	LDA airq_ycoord_speed_1, X
	CMP #$02
	BCS @max
	LDX z:zcurrent_objects_index_handle
	LDY #$46
	JSR _frameset
	LDA #$10
	JSR @timer
	LDY #objects_squidon_missile
	JSR _set_object
	BCS @exist_2
	LDY z:zcurrent_objects_index_handle
	LDA aobject_toward, Y
	STA aobject_toward, X
	LDA #$01
	JSR _run_trajectory_1
	TYA
	STA airq_ycoord_speed_1, X
	TAX
	INC airq_ycoord_speed_1, X
	LDA #$20
	JSR @timer

@exist_2:
	LDX z:zcurrent_objects_index_handle
	LDY #$47
	JSR _frameset
	LDA #$08
	JSR @timer
	LDY #$44
	JSR _frameset

@max:
	JMP @mainloop

@timer:
	STA airq_ycoord_speed_2, X
	PLA
	STA airq_ycoord_speed_fraction_3, X
	PLA
	STA airq_ycoord_speed_3, X

@loop:
	JSR _check_weapon_damage_explosion
	DEC airq_ycoord_speed_2, X
	BNE @loop
	LDA airq_ycoord_speed_3, X
	PHA
	LDA airq_ycoord_speed_fraction_3, X
	PHA
	RTS
