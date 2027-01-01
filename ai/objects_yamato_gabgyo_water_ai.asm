	;frameset, palette, gfx, collision, hp, damage
	.BYTE $10, $00, $30, $01, 0, 0 | object_megaman_none_and_weapon_hit 

_objects_yamato_gabgyo_water_ai:
	JSR _set_object_parameter
	LDA #$08
	STA airq_ycoord_speed_fraction_1, X

@loop:
	JSR _set_object_killed
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop
	JMP _run_objects_ai_hidden
