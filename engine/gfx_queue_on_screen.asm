_asm_gfx_queue_on_screen:
	LDA alast_screen_gfx_queue
	CMP z:zscreen_xcoord_high
	BEQ @skip
	LDA z:zscreen_xcoord_low
	BEQ @skip
	CMP #$07
	LDY z:zscreen_xcoord_high
	STY alast_screen_gfx_queue
	BCS @had_scrolled
	INY
	JSR _asm_function_45
	RTS

@had_scrolled:
	CMP #$F8
	BCC @skip
	JSR _asm_function_45

@skip:
	RTS

_asm_load_object_set:
	TYA
	PHA
	STY z:zbankswitch_index
	LDA z:zscroll_forward_reverse_flags
	CMP #$02
	BNE @not_reverse
	INC z:zbankswitch_index

@not_reverse:
	LDY #$FF

@loop:
	INY
	LDA (zobjects_screen_start_pointer), Y
	BMI @end
	CMP z:zbankswitch_index
	BNE @loop
	STY anext_enemy_on_stage
	STY aprevious_enemy_on_stage

@end:
	PLA
	TAY

_asm_function_45:
	LDA #$07
	STA z:zoam_gfx_queue_index_ram
	STY z:zbankswitch_index
	LDY #$07

@loop_1:
	LDA agfx_queue, Y
	STA aoam_gfx_queue, Y
	DEY
	BPL @loop_1
	LDY #$FF

@mainloop:
	INY
	LDA (zobjects_screen_start_pointer), Y
	BMI @end
	CMP z:zbankswitch_index
	BCC @mainloop
	BNE @end
	LDA (zobjects_set_pointer), Y
	CMP #$80
	BEQ @mainloop
	TAX
	LDA objects_ai_lo_pointers, X
	STA z:z08
	LDA objects_ai_hi_pointers, X
	STA z:z09
	DEC z:z09
	TYA
	PHA
	LDY #$FC
	LDA objects_ai_bank_pointers, X
	JSR _find_gfx
	TAY
	BEQ @had_set
	LDY #$07

@loop_2:
	CMP aoam_gfx_queue, Y
	BEQ @had_set
	DEY
	BPL @loop_2
	LDX z:zoam_gfx_queue_index_ram
	BMI @max
	STA aoam_gfx_queue, X
	DEC z:zoam_gfx_queue_index_ram

@max:
	JSR _gfx_queue

@had_set:
	PLA
	TAY
	JMP @mainloop

@end:
	RTS
