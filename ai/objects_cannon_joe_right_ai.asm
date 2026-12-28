	;frameset, palette, gfx, collision, hp, damage
	.BYTE $8C, $1D, $1C, $02, 5, 4 | object_megaman_damaged_and_weapon_damage_1

_objects_cannon_joe_right_ai:
	JSR _set_object_parameter
	LDA #objects_horizontal_reverse
	STA aobject_flag, X
	LDA #$04
	STA aobject_toward, X
	JMP _objects_cannon_joe_ai_common
