_specific_weapon_ai:
	LDA aobject_damege_by_weapon, X
	LSR
	LSR
	LSR
	LSR
	TAY
	LDA @lo_jumptable, Y
	STA z:z08
	LDA @hi_jumptable, Y
	STA z:z09
	JMP (z08)

@wind:
	LDA aobject_flag, X
	AND #~objects_invisible
	STA aobject_flag, X
	LDA aobject_hp, X
	SEC
	SBC #$02
	BPL @nothing

@blowing:
	STA aobject_hp, X
	JSR _read_next_data_objects_ai
	LDA #$FC
	STA z:zobject_ycoord_speed_high
	LDA #$00
	STA z:zobject_xcoord_speed_high
	JSR _object_moving
	JSR _set_object_edge_flags
	BCC @blowing
	JMP _run_objects_ai_hidden

@nothing:
	RTS

@lo_jumptable:
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @wind
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @nothing

@hi_jumptable:
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @wind
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @nothing
