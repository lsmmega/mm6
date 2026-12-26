	;frameset, palette, gfx, collision, hp, damage
	.BYTE $15, $00, $00, $0B, 127, 0 | object_megaman_got_item_and_weapon_none

_objects_large_weapon_capsule_ai:
	JSR _item_tsa_collision

@loop:
	LDA #<large_item_collision_offset_table
	STA z:z08
	LDA #>large_item_collision_offset_table
	STA z:z09
	JSR _run_item_alive
	LDA aobject_damege_by_weapon, X
	BEQ @loop
	JSR _check_energy_balancer
	JSR _set_item_got
	LDA #$0A
	STA airq_ycoord_speed_fraction_1, X

@refilling:
	JSR _weapon_capsule_refill
	DEC airq_ycoord_speed_fraction_1, X
	BNE @refilling
	JMP _run_objects_ai_hidden
