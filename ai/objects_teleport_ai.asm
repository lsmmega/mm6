	;frameset, palette, gfx, collision, hp, damage
	.BYTE $A9, $00, $71, $00, 0, 0 | object_megaman_none_and_weapon_hit

_objects_teleport_ai:
	JSR _set_object_parameter
	LDA z:zscreen_xcoord_high
	CMP #$08
	BNE @not_refighting
	LDA #$00
	STA z:zbankswitch_index
	STA z:z00
	LDA #$10
	STA z:z01
	JSR _tsa
	LDA z:zbankswitch_index
	CMP #$10
	BNE @hidden

@not_refighting:
@loop:
	JSR _read_next_data_objects_ai
	JMP @loop

@hidden:
	JMP _run_objects_ai_hidden
