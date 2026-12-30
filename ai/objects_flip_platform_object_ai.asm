	;frameset, palette, gfx, collision, hp, damage
	.BYTE $b4, $2A, $1F, $18, 2, 0 | object_megaman_block_and_weapon_none

_objects_flip_platform_object_ai:
	JSR _set_object_parameter
	LDA aobject_flag, X
	ORA #objects_invisible
	STA aobject_flag, X

@loop:
	JSR _read_next_data_objects_ai
	LDA airq_ycoord_speed_1, X
	TAY
	LDA aobject_id, Y
	BNE @loop
	JMP _run_objects_ai_hidden
