	;frameset, palette, gfx, collision, hp, damage
	.BYTE $B9, $28, $26, $1C, 0, 3 | object_megaman_damaged_and_weapon_recoiled

_objects_cyber_gabyoall_2_ai:
	JSR _set_object_parameter
	JMP _objects_cyber_gabyoall_ai_common
