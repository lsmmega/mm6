	;frameset, palette, gfx, collision, hp, damage
	.BYTE $BE, $2D, $27, $01, 3, 2 | object_megaman_damaged_and_weapon_penetrate

_objects_pandeeta_bullet_horizontal_ai:
	JSR _set_object_parameter
	LDA #$28
	STA z:z00
	LDA #$00
	STA z:z01
	LDA #$00
	STA airq_ycoord_speed_fraction_1, X
	JSR _check_distance
	LDA z:zbankswitch_index
	BNE @shoot
	LDY #objects_bullet_throwed
	JSR _set_object
	BCS @exist
	LDA #$BF
	STA airq_ycoord_speed_fraction_1, X
	LDA #$20
	STA aobject_frameset_bank, X
	LDY z:zcurrent_objects_index_handle
	LDA #$03
	JSR _run_trajectory_with_objects

@exist:
	JMP _run_objects_ai_hidden

@shoot:
	track_queue track_enemy_bullet
	LDY #$BE
	JSR _frameset

@loop:
	JSR _set_object_killed
	LDY #$07
	JSR _set_object_toward_speed_without_index_handle
	JMP @loop
