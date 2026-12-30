	;frameset, palette, gfx, collision, hp, damage
	.BYTE $A4, $2A, $1F, $08, 2, 0 | object_megaman_none_and_weapon_hit

_objects_flip_platform_ai:
	JSR _set_object_parameter
	JSR _check_distance_and_set_face
	LDA zcurrent_stage
	CMP #stage_wily1
	BNE @not_wily_1
	LDA #$0C
	STA aobject_toward, X
	JSR _set_object_toward

@not_wily_1:
@exist:
@mainloop:
	JSR _set_object_killed
	LDY #$A4
	JSR _frameset
	JSR _set_object_toward
	LDY #objects_flip_platform_object
	JSR _set_object
	BCS @exist
	LDY zcurrent_objects_index_handle
	TXA
	STA airq_ycoord_speed_fraction_1, Y
	TYA
	STA airq_ycoord_speed_1, X
	LDA aobject_toward, Y
	STA aobject_toward, X
	LDA #$0C
	JSR _run_trajectory_1
	LDX zcurrent_objects_index_handle

@not_standing:
	LDA #$00
	STA aobject_damege_by_weapon, Y
	JSR _set_object_killed
	LDA airq_ycoord_speed_fraction_1, X
	TAY
	LDA aobject_damege_by_weapon, Y
	CMP #object_megaman_block_and_weapon_recoiled
	BNE @not_standing
	LDA airq_ycoord_speed_fraction_1, X
	TAY
	LDA aobject_ycoord_low, Y
	CMP aobject_ycoord_low
	BCC @not_standing
	LDA #$14
	STA airq_ycoord_speed_1, X

@standing:
	JSR _set_object_killed
	DEC airq_ycoord_speed_1, X
	BNE @standing
	LDA airq_ycoord_speed_fraction_1, X
	TAY
	LDA #$00
	STA aobject_damege_by_weapon, Y
	STA aobject_id, Y
	LDA #$0B
	STA airq_ycoord_speed_1, X
	LDY #$A5
	JSR _frameset

@switching:
	JSR _set_object_killed
	DEC airq_ycoord_speed_1, X
	BNE @switching
	LDA aobject_toward, X
	EOR #%00001000
	STA aobject_toward, X
	BNE @mainloop
