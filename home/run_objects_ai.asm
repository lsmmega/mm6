objects_toward_table:
	.BYTE $00, $01, $02, $02

_run_objects_ai:
	LDA z:zjoy1_pressed
	AND #right_button | left_button
	TAY
	LDA objects_toward_table, Y
	STA z:zobjects_toward
	LDA z:zjoy1_pressed_bits
	AND #a_button
	STA z:za_button_flag
	LDA #$3E
	JSR _push_bankswitch
	TSX
	STX z:zobjects_stack_temp
	LDA #$16
	STA z:zcurrent_objects_index_handle

_run_objects_ai_loop:
	LDX z:zcurrent_objects_index_handle
	LDA aobject_id, X
	BEQ _run_objects_ai_skip
	LDA aobject_bank, X
	TAY
	JSR _entire_bankswitch
	LDA aobject_lo_pointer, X
	STA z:z08
	LDA aobject_hi_pointer, X
	STA z:z09
	JSR _run_objects_ai_jmp
	JMP _run_objects_ai_done

_run_objects_ai_hidden:
	LDX z:zcurrent_objects_index_handle
	LDA #$00
	STA aobject_id, X
	LDA #$FF
	STA aobject_index, X
	STA aobject_hp, X
	JMP _run_objects_ai_done

_read_next_data_objects_ai:
	LDX z:zcurrent_objects_index_handle
	PLA
	CLC
	ADC #$01
	STA aobject_lo_pointer, X
	PLA
	ADC #$00
	STA aobject_hi_pointer, X

_run_objects_ai_done:
	LDX z:zobjects_stack_temp
	TXS

_run_objects_ai_skip:
	DEC z:zcurrent_objects_index_handle
	BPL _run_objects_ai_loop
	JSR _pull_bankswitch
	RTS

_run_objects_ai_jmp:
	JMP (z08)
