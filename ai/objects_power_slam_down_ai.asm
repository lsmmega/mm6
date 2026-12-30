	;frameset, palette, gfx, collision, hp, damage
	.BYTE $13, $4D, $32, $01, 0, 0 | object_megaman_none_and_weapon_hit

_objects_power_slam_down_ai:
	JSR _set_object_parameter
	JSR _set_object_toward
	LDA #$06
	STA airq_ycoord_speed_fraction_1, X

@loop:
	JSR _set_object_killed
	INC aobject_ycoord_low, X
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop
	JMP _run_objects_ai_hidden
