	;frameset, palette, gfx, collision, hp, damage
	.BYTE $16, $4E, $41, $01, 0, 0 | object_megaman_none_and_weapon_hit

_objects_leaf_ai:
	JSR _set_object_parameter
	LDA #<@probability_table
	STA z:z08
	LDA #>@probability_table
	STA z:z09
	JSR _probability
	LDA @toward_table, Y
	STA aobject_toward, X

@loop:
	JSR _set_object_killed
	JSR _set_object_killed
	LDY #$07
	JSR _set_object_toward_speed_without_index_handle
	JMP @loop

@probability_table:
	.BYTE $2A, $2B, $2A, $2B, $2A, $2B

@toward_table:
	.BYTE $09, $08, $09, $08, $09, $08
