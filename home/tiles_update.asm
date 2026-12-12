_callasm_tiles_update:
@no_tiles_update:
	JSR _thread_wait

@loop:
	LDA agfx_queue_index
	AND #%00000111
	STA agfx_queue_index
	CMP agfx_queue_index + 1
	BEQ @no_tiles_update
	TAX
	LDA agfx_queue, X
	JSR _find_tiles_pointer
	JSR _calc_tiles_pointer
	LDX agfx_queue_index
	LDA #$00
	STA agfx_queue, X
	INC agfx_queue_index
	JMP @loop

_calc_tiles_pointer:
@loop:
	LDA #$00
	STA z:ztotal_tiles_size

@no_tiles_update:
	JSR _thread_wait
	LDA z:ztotal_tiles_size
	BEQ @no_tiles_update
	CLC
	ADC z:ztiles_ppu_address
	STA z:ztiles_ppu_address
	LDA #$00
	ADC z:ztiles_ppu_address + 1
	STA z:ztiles_ppu_address + 1
	LDA z:ztotal_tiles_size
	CLC
	ADC z:ztiles_address
	STA z:ztiles_address
	LDA #$00
	ADC z:ztiles_address + 1
	STA z:ztiles_address + 1
	LDA z:ztiles_size
	SEC
	SBC z:ztiles_size_rate
	STA z:ztiles_size
	BNE @loop
	STA z:ztiles_address + 1
	RTS

_find_tiles_pointer:
	LDY #$00
	STY z:ztiles_pointer + 1
	ASL
	ROL z:ztiles_pointer + 1
	ASL
	ROL z:ztiles_pointer + 1
	CLC
	ADC #$00
	STA z:ztiles_pointer
	LDA z:ztiles_pointer + 1
	ADC #$80
	STA z:ztiles_pointer + 1
	LDA #$37
	JSR _push_bankswitch
	LDA (ztiles_pointer), Y
	STA z:ztiles_size
	LDA #$00
	STA z:ztiles_ppu_address + 1
	INY
	LDA (ztiles_pointer), Y
	ASL
	ROL z:ztiles_ppu_address + 1
	ASL
	ROL z:ztiles_ppu_address + 1
	ASL
	ROL z:ztiles_ppu_address + 1
	ASL
	ROL z:ztiles_ppu_address + 1
	STA z:ztiles_ppu_address
	INY
	LDA (ztiles_pointer), Y
	STA z:ztiles_address
	INY
	LDA (ztiles_pointer), Y
	AND #%00000001
	ASL z:ztiles_address
	ROL
	ASL z:ztiles_address
	ROL
	ASL z:ztiles_address
	ROL
	ASL z:ztiles_address
	ROL
	ORA #$80
	STA z:ztiles_address + 1
	LDA (ztiles_pointer), Y
	AND #%10000000
	LSR
	LSR
	LSR
	ORA z:ztiles_ppu_address + 1
	STA z:ztiles_ppu_address + 1
	LDA (ztiles_pointer), Y
	AND #%01111110
	LSR
	STA z:ztiles_bank
	JSR _pull_bankswitch
	RTS
