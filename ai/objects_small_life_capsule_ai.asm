	;frameset, palette, gfx, collision, hp, damage
	.BYTE $12, $00, $00, $0B, 127, 0 | object_megaman_got_item_and_weapon_none

_objects_small_life_capsule_ai:
	JSR _item_tsa_collision

@loop:
	LDA #<small_item_collision_offset_table
	STA z:z08
	LDA #>small_item_collision_offset_table
	STA z:z09
	JSR _run_item_alive
	LDA aobject_damege_by_weapon, X
	BEQ @loop
	JSR _set_item_got
	JSR _life_capsule_refill
	JSR _life_capsule_refill

_item_is_invisible:
	JMP _run_objects_ai_hidden
