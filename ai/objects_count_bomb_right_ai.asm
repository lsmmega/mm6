	;frameset, palette, gfx, collision, hp, damage
	.BYTE $74, $00, $10, $0F, 0, 0 | object_megaman_block_and_weapon_recoiled

_objects_count_bomb_right_ai:
	JSR _set_object_parameter
	LDA #$03
	STA aobject_toward, X
	LDA #$00
	STA aobject_damege_by_weapon, X
	JMP _objects_count_bomb_main
