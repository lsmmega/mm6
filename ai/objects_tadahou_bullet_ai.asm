	;frameset, palette, gfx, collision, hp, damage
	.BYTE $0B, $00, $2E, $01, 2, 3 | object_megaman_damaged_and_weapon_penetrate

_objects_tadahou_bullet_ai:
	JSR _set_object_parameter
	track_queue track_enemy_bullet

@loop:
	JSR _set_object_killed
	LDY #$06
	JSR _set_object_toward_speed_without_index_handle
	JMP @loop
