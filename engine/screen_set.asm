_asm_no_screen_set:
	STX z:zscreen_tiles
	LDA adraw_tiles_track_queue_flags
	BEQ @no_draw_with_track_queue
	JSR _draw_screen_with_track_queue

@no_draw_with_track_queue:
@loop:
	LDA z:zscreen_tiles
	CMP #$31
	BCC @l31
	JSR _thread_wait
	JMP @loop

@l31:
	LDX z:z03
	PLA
	TAY
	RTS

_asm_screen_set:
	TAX
	STX z:z03
	TYA
	PHA
	LDA screen_hi_pointers, X
	STA z:zscreen_set_pointer + 1
	LDA screen_lo_pointers, X
	STA z:zscreen_set_pointer
	LDY #$00

@loop_1:
	LDX z:zscreen_tiles
	STY z:z00
	LDA z:zscreen_set_pointer
	CLC
	ADC z:z00
	STA z:zscreen_set_pointer
	LDA z:zscreen_set_pointer + 1
	ADC #$00
	STA z:zscreen_set_pointer + 1
	LDY #$00
	LDA (zscreen_set_pointer), Y
	BEQ _asm_no_screen_set
	INY
	STA z:z01
	AND #%00111111
	STA adraw_screen_tiles_1, X
	INX
	LDA z:z01
	BIT bittest6
	BEQ @dont_set_current_ppu_address
	LDA z:z0B
	STA adraw_screen_tiles_1, X
	STA z:z02
	INX
	LDA z:z0A
	STA adraw_screen_tiles_1, X
	INX
	BNE @next

@dont_set_current_ppu_address:
	LDA (zscreen_set_pointer), Y
	INY
	STA z:z02
	BIT bittest6
	BEQ @dont_increase_ppu_address_by_hex
	AND #%00111111
	CLC
	ADC z:z0A
	STA z:z0A
	LDA z:z0B
	ADC #$00
	STA z:z0B
	STA adraw_screen_tiles_1, X
	INX
	LDA z:z0A
	STA adraw_screen_tiles_1, X
	INX
	BNE @next

@dont_increase_ppu_address_by_hex:
	AND #%00111111
	ORA z:zadditional_nametable
	STA z:z0B
	STA adraw_screen_tiles_1, X
	INX
	LDA (zscreen_set_pointer), Y
	INY
	STA z:z0A
	STA adraw_screen_tiles_1, X
	INX

@next:
	LDA z:z01
	AND #%00111111
	CLC
	ADC z:z0A
	STA z:z0A
	LDA z:z0B
	ADC #$00
	STA z:z0B
	LDA z:z01
	BIT bittest7
	BNE @increase_hex_value_by_1
	AND #%00111111
	STA z:z01
	LDA z:z02
	BIT bittest7
	BNE @copy_hex_value

@loop_2:
	LDA (zscreen_set_pointer), Y
	INY
	STA adraw_screen_tiles_1, X
	INX
	DEC z:z01
	BNE @loop_2
	BEQ @done

@increase_hex_value_by_1:
	AND #%00111111
	STA z:z01
	LDA (zscreen_set_pointer), Y
	INY
	CLC

@loop_3:
	STA adraw_screen_tiles_1, X
	INX
	ADC #$01
	DEC z:z01
	BNE @loop_3
	BEQ @done

@copy_hex_value:
	LDA (zscreen_set_pointer), Y
	INY

@loop_4:
	STA adraw_screen_tiles_1, X
	INX
	DEC z:z01
	BNE @loop_4

@done:
	STX z:zscreen_tiles
	CPX #$30
	BCC @l30
	LDA z:zppu_mask
	BNE @enable
	STY z:z00
	JSR _screen_tiles
	LDA z:zppu_ctrl
	STA PPU_CTRL
	LDY z:z00
	JMP @loop_1

@enable:
	LDA adraw_tiles_track_queue_flags
	BEQ @no_draw_with_track_queue
	JSR _draw_screen_with_track_queue

@no_draw_with_track_queue:
	JSR _thread_wait

@l30:
	JMP @loop_1

_draw_screen_with_track_queue:
	LDX z:zscreen_tiles
	BEQ @draw_done
	STX z:z00
	LDX #$04

@loop_2:
	LDA adraw_screen_tiles_1
	STA z:z01

@loop_1:
	LDA #$01
	STA adraw_screen_tiles_1
	LDA #$04
	STA z:zscreen_tiles
	LDA adraw_tiles_track_queue
	BEQ @no_track_queue
	STA z:ztrack_queue

@no_track_queue:
	LDA aopening_subtitle_timer
	JSR _thread_timer_set
	LDA adraw_screen_tiles_1, X
	STA adraw_screen_tiles_1 + $03
	INX
	LDA adraw_screen_tiles_1 + $02
	CLC
	ADC #$01
	STA adraw_screen_tiles_1 + $02
	LDA #$00
	ADC adraw_screen_tiles_1 + $01
	STA adraw_screen_tiles_1 + $01
	DEC z:z01
	BNE @loop_1
	LDA adraw_screen_tiles_1 + $03
	STA adraw_screen_tiles_1
	LDA adraw_screen_tiles_1, X
	STA adraw_screen_tiles_1 + $01
	INX
	LDA adraw_screen_tiles_1, X
	STA adraw_screen_tiles_1 + $02
	INX
	LDA adraw_screen_tiles_1, X
	STA adraw_screen_tiles_1 + $03
	INX
	CPX z:z00
	BCC @loop_2

@draw_done:
	LDA #$00
	STA adraw_tiles_track_queue
	RTS
