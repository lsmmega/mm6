	;frameset, palette, gfx, collision, hp, damage
	.BYTE $11, $00, $00, $0B, 127, 0 | object_megaman_got_item_and_weapon_none

_objects_e_tank_ai:
	JSR _item_tsa_collision

@loop:
	LDA #<large_item_collision_offset_table
	STA z:z08
	LDA #>large_item_collision_offset_table
	STA z:z09
	JSR _run_item_alive
	LDA aobject_damege_by_weapon, X
	BEQ @loop
	track_queue track_1up
	JSR _set_item_got
	LDA ae_tank
	CMP #$09
	BEQ @max
	INC ae_tank

@max:
	JMP _run_objects_ai_hidden
