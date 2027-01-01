	;frameset, palette, gfx, collision, hp, damage
	.BYTE $1D, $E6, $35, $2A, 1, 3 | object_megaman_damaged_and_weapon_damage_1

_objects_jet_buton_ai:
	JSR _set_object_parameter
	JSR _check_distance_and_set_face

@loop:
	JSR _check_weapon_damage_killed
	LDY #$0A
	JSR _set_object_toward_speed_without_index_handle
	JMP @loop
