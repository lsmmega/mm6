	;frameset, palette, gfx, collision, hp, damage
	.BYTE $09, $00, $00, $00, 0, 0 | object_megaman_none_and_weapon_hit

_objects_enemies_killed_ai:
	LDA #$FF
	STA aobject_index, X
	LDA #$00
	STA aobject_damage_set, X
	LDY #$09
	JSR _frameset
	LDA #$0A
	STA airq_ycoord_speed_fraction_1, X

@loop:
	JSR _set_object_edge_flags
	BCS @oob
	JSR _read_next_data_objects_ai
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop

@oob:
	LDA #<@item_base_probability_table
	STA z:z08
	LDA #>@item_base_probability_table
	STA z:z09
	JSR _probability
	TYA
	BNE @no_item
	LDA #<@item_drop_probability_table
	STA z:z08
	LDA #>@item_drop_probability_table
	STA z:z09
	JSR _random
	JSR _probability
	LDA @item_drop_table, Y
	TAY
	callasm asm_object_set
	JMP _run_objects_ai_done

@no_item:
	JMP _run_objects_ai_hidden

@item_base_probability_table:
;drop, none
	.BYTE $1F, $E0

@item_drop_probability_table:
	.BYTE $18
	.BYTE $5F
	.BYTE $20
	.BYTE $58
	.BYTE $10

@item_drop_table:
	.BYTE objects_large_life_capsule
	.BYTE objects_small_life_capsule
	.BYTE objects_large_weapon_capsule
	.BYTE objects_small_weapon_capsule
	.BYTE objects_1up

squidon_ice_collision_offset_table:
	.BYTE +8, +4, +8, -4, -8, +4, -8, -4
	.BYTE -8, +8, +8, +8, -8, -8, +8, -8
