_mainrun:
	track_queue set_sfx_pitch_tune
	LDA #sprite_table_right | nmi_enable
	STA z:zppu_ctrl
	STA PPU_CTRL
	LDA #background_enable | sprite_enable
	STA z:zppu_mask
	CLI
	thread_call callasm_3eccb1
	thread_call callasm_tiles_update

_mainrun_loop:
	stack_pointers $FF
	STX z:zthread_index

@check_thread:
	LDY #$00

@check_thread_loop:
	LDA a:zthread_flag, Y
	BMI @skip
	CMP #$04
	BCS @check_thread_call

@skip:
	INY
	CPY #$04
	BNE @check_thread_loop
	LDA #$00
	STA z:znmi_wait

@loop_wait:
	LDA z:znmi_wait
	BEQ @loop_wait
	JMP @check_thread

@check_thread_call:
	STY z:zthread_index
	LDA a:zthread_upper_bank, Y
	JSR _push_bankswitch
	LDA a:zthread_lower_bank, Y
	JSR _lower_bankswitch
	LDA a:zthread_flag, Y
	LDX #$02
	STX z:zthread_flag, Y
	CMP #$08
	BEQ @callset
	LDA a:zthread_stack_pointer, Y
	STA z:z10
	LDX z:zthread_lo, Y
	TXS
	PLY
	PLX
	PLA
	RTS

@callset:
	LDX z:zthread_index
	LDA @stackcall_index_table, X
	TAX
	TXS
	LDA a:zthread_lo, Y
	STA z:zthread_pointer
	LDA a:zthread_hi, Y
	STA z:zthread_pointer + 1
	JMP (zthread_pointer)

@stackcall_index_table:
	.BYTE $3F, $5F, $7F, $9F

_thread_call:
	LDA thread_call_stack_pointers_index_table, X
	TAY
	LDA #$08
	STA a:zthread_flag, Y
	LDA thread_call_lo_jumptable, X
	STA a:zthread_lo, Y
	LDA thread_call_hi_jumptable, X
	STA a:zthread_hi, Y
	LDA thread_call_bank_table, X
	STA a:zthread_upper_bank, Y
	STA a:zthread_lower_bank, Y
	RTS

_clean_thread_call_flag:
	LDY z:zthread_index
	LDA #$00
	STA a:zthread_flag, Y
	JMP _mainrun_loop

_clean_thread_flag:
	LDA #$00
	STA a:zthread_flag, Y
	RTS

_thread_timer_set:
	STA z:zthread_pointer
	PHA

_thread_wait_nz:
	PHX
	PHY
	LDY z:zthread_index
	LDA z:z10
	STA a:zthread_stack_pointer, Y
	LDA z:zlast_bank_data_1
	STA a:zthread_upper_bank, Y
	LDA z:zlast_bank_data_2
	STA a:zthread_lower_bank, Y
	LDA z:zthread_pointer
	STA a:zthread_timer, Y
	LDA #$01
	STA a:zthread_flag, Y
	TSX
	STX z:zthread_lo, Y
	LDA z:ztrack_queue
	CMP #set_sfx_pitch_tune
	BEQ @track_queue_done
	JSR _audio_queue
	track_queue set_sfx_pitch_tune

@track_queue_done:
	JMP _mainrun_loop

_thread_wait:
	PHA
	LDA #$01
	STA z:zthread_pointer
	BNE _thread_wait_nz

thread_call_stack_pointers_index_table:
	.BYTE 0
	.BYTE 3
	.BYTE 1
	.BYTE 2
	.BYTE 2
	.BYTE 1
	.BYTE 2
	.BYTE 2
	.BYTE 2
	.BYTE 2
	.BYTE 2
	.BYTE 2
	.BYTE 2
	.BYTE 2
	.BYTE 2
	.BYTE 2
	.BYTE 2
	.BYTE 2
	.BYTE 2
	.BYTE 2
	.BYTE 2
	.BYTE 2
	.BYTE 2
	.BYTE 2
	.BYTE 2
	.BYTE 2
	.BYTE 2

thread_call_hi_jumptable:
	.HIBYTES $CCB1
	.HIBYTES _callasm_tiles_update
	.HIBYTES $90E2
	.HIBYTES $D4BB
	.HIBYTES $90FC
	.HIBYTES $F1B0
	.HIBYTES $9100
	.HIBYTES $87B0
	.HIBYTES $F1D1
	.HIBYTES $9104
	.HIBYTES $9108
	.HIBYTES $910C
	.HIBYTES $9110
	.HIBYTES $91A8
	.HIBYTES $9118
	.HIBYTES $91B2
	.HIBYTES $91B7
	.HIBYTES $91BC
	.HIBYTES $91C1
	.HIBYTES $9114
	.HIBYTES $91C6
	.HIBYTES $8BCA
	.HIBYTES $BEB9
	.HIBYTES $9F93
	.HIBYTES $BCEB
	.HIBYTES $8C05
	.HIBYTES $91AD

thread_call_lo_jumptable:
	.LOBYTES $CCB1
	.LOBYTES _callasm_tiles_update
	.LOBYTES $90E2
	.LOBYTES $D4BB
	.LOBYTES $90FC
	.LOBYTES $F1B0
	.LOBYTES $9100
	.LOBYTES $87B0
	.LOBYTES $F1D1
	.LOBYTES $9104
	.LOBYTES $9108
	.LOBYTES $910C
	.LOBYTES $9110
	.LOBYTES $91A8
	.LOBYTES $9118
	.LOBYTES $91B2
	.LOBYTES $91B7
	.LOBYTES $91BC
	.LOBYTES $91C1
	.LOBYTES $9114
	.LOBYTES $91C6
	.LOBYTES $8BCA
	.LOBYTES $BEB9
	.LOBYTES $9F93
	.LOBYTES $BCEB
	.LOBYTES $8C05
	.LOBYTES $91AD

thread_call_bank_table:
	.BYTE $3E
	.BYTE <.BANK (_callasm_tiles_update)
	.BYTE $3B
	.BYTE $3E
	.BYTE $3B
	.BYTE $3E
	.BYTE $3B
	.BYTE $39
	.BYTE $3B
	.BYTE $3B
	.BYTE $3B
	.BYTE $3B
	.BYTE $3B
	.BYTE $3B
	.BYTE $3B
	.BYTE $3B
	.BYTE $3B
	.BYTE $3B
	.BYTE $3B
	.BYTE $3B
	.BYTE $3B
	.BYTE $3B
	.BYTE $3D
	.BYTE $39
	.BYTE $3B
	.BYTE $3B
	.BYTE $3B
