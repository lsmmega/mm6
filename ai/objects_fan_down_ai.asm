	;frameset, palette, gfx, collision, hp, damage
	.BYTE $8F, $30, $28, $18, 2, 0 | object_megaman_none_and_weapon_hit

_objects_fan_down_ai:
	JSR _set_object_parameter
	LDA #objects_vertical_reverse
	STA aobject_flag, X
	JMP _objects_fan_ai_common
