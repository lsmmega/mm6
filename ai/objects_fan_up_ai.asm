	;frameset, palette, gfx, collision, hp, damage
	.BYTE $8F, $30, $28, $18, 2, 0 | object_megaman_none_and_weapon_hit

_objects_fan_up_ai:
	JSR _set_object_parameter

_objects_fan_ai_common:
	LDA #$00
	STA airq_ycoord_speed_fraction_1, X

@loop:
	JSR _set_object_killed
	LDA #$10
	STA z:z00
	LDA #$00
	STA z:z01
	JSR _check_distance
	LDA z:zbankswitch_index
	BNE @blow
	STA airq_ycoord_speed_fraction_1, X
	BEQ @loop

@blow:
	LDA airq_ycoord_speed_fraction_1, X
	BNE @loop
	track_queue track_fan
	LDA #$01
	STA airq_ycoord_speed_fraction_1, X
	BNE @loop
