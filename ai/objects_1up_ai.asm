	;frameset, palette, gfx, collision, hp, damage
	.BYTE $16, $00, $00, $0B, 127, 0 | object_megaman_got_item_and_weapon_none

_objects_1up_ai:
	JSR _item_tsa_collision

@loop:
	LDA #<large_item_collision_offset_table
	STA z:z08
	LDA #>large_item_collision_offset_table
	STA z:z09
	JSR _run_item_alive
	LDA aobject_damege_by_weapon, X
	BEQ @loop
	JSR _set_item_got
	LDA #$00
	STA aobject_damege_by_weapon, X
	track_queue track_1up
	LDA z:z1up
	CLC
	ADC #$01
	CMP #$0A
	BCC @not_max
	LDA #$09

@not_max:
	STA z:z1up
	JMP _run_objects_ai_hidden
