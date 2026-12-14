_draw_sprites:
	LDA #$00
	STA z:zsprites_pointer

_draw_sprites_common:
	TXA
	PHA
	JSR _push_sprites_stack
	LDX #$16
	LDA z:znmi_frame
	LSR
	BCC @even

@loop_1:
	TXA
	STA asprites_object_id_ram_index, X
	DEX
	BPL @loop_1
	BMI @done

@even:
	LDY #$00

@loop_2:
	TYA
	STA asprites_object_id_ram_index, X
	INY
	DEX
	BPL @loop_2

@done:
	LDA #$3E
	JSR _push_bankswitch
	LDY #$16
	STY z:z06

@loop_3:
	LDY z:z06
	LDX asprites_object_id_ram_index, Y
	LDA aobject_id, X
	BEQ @skip
	LDA aobject_flag, X
	AND #objects_frameset_stop
	BNE @skip
	LDA aobject_frameset_bank, X
	TAY
	JSR _entire_bankswitch
	DEC aobject_frameset_timer, X
	BNE @nz
	INC aobject_frameset_process, X
	INC aobject_frameset_process, X
	LDA aobject_frameset_process, X
	CMP aobject_frameset_length, X
	BCC @process
	LDA #$00
	STA aobject_frameset_process, X

@process:
	TAY
	INY
	INY
	LDA aobject_frameset_lo_pointer, X
	STA z:z08
	LDA aobject_frameset_hi_pointer, X
	STA z:z09
	LDA (z08), Y
	STA aobject_frameset_timer, X

@nz:
	LDA aobject_flag, X
	AND #objects_invisible
	BNE @skip
	LDA aobject_ycoord_high, X
	BNE @skip
	LDA aobject_xcoord_low, X
	SEC
	SBC z:zscreen_xcoord
	CMP #$04
	BCC @skip
	STA z:z00
	JSR _run_oam
	TXA
	BEQ @max

@skip:
	DEC z:z06
	BPL @loop_3
	LDX z:zsprites_pointer
	LDA #$F0

@loop_4:
	STA aoam_y, X
	INX
	INX
	INX
	INX
	BNE @loop_4
	JSR _pull_bankswitch
	JSR _pull_sprites_stack
	PLA
	TAX
	RTS

@max:
	JSR _pull_bankswitch
	JSR _pull_sprites_stack
	INC z:zsprites_pointer
	PLA
	TAX
	RTS

;unknown
	.BYTE $00 << 4
	.BYTE $01 << 4
	.BYTE $02 << 4
	.BYTE $03 << 4
	.BYTE $04 << 4
	.BYTE $05 << 4
	.BYTE $06 << 4
	.BYTE $07 << 4
	.BYTE $08 << 4
	.BYTE $09 << 4
	.BYTE $0A << 4
	.BYTE $0B << 4
	.BYTE $0C << 4
	.BYTE $0D << 4
	.BYTE $0E << 4
	.BYTE $0F << 4

oam_direction_lo_pointers:
	.LOBYTES _oam_run_regular
	.LOBYTES _oam_run_horizontal_reverse
	.LOBYTES _oam_run_vertical_reverse
	.LOBYTES _oam_run_horizontal_vertical_reverse

oam_direction_hi_pointers:
	.HIBYTES _oam_run_regular
	.HIBYTES _oam_run_horizontal_reverse
	.HIBYTES _oam_run_vertical_reverse
	.HIBYTES _oam_run_horizontal_vertical_reverse

;unknown
	LDX z:zsprites_pointer
	RTS

_run_oam:
	LDA aobject_ycoord_low, X
	SEC
	SBC z:zscreen_ycoord
	STA z:z01
	LDA aobject_flag, X
	AND #objects_background | objects_horizontal_reverse | objects_vertical_reverse
	STA z:zoam_attributes
	ASL
	ROL
	ROL
	AND #%00000011
	TAY
	LDA oam_direction_lo_pointers, Y
	STA z:z08
	LDA oam_direction_hi_pointers, Y
	STA z:z09
	LDY #$00
	LDA aobject_frameset_lo_pointer, X
	STA z:z0A
	LDA aobject_frameset_hi_pointer, X
	STA z:z0B
	LDA (z0A), Y
	ASL
	LDY aobject_frameset_process, X
	INY
	LDA (z0A), Y
	TAY
	LDA oam_sprites_lower_lo_pointers, Y
	STA z:z0C
	LDA oam_sprites_lower_hi_pointers, Y
	STA z:z0D
	BCC @not_use_upper
	LDA oam_sprites_upper_lo_pointers, Y
	STA z:z0C
	LDA oam_sprites_upper_hi_pointers, Y
	STA z:z0D

@not_use_upper:
	LDY #$00
	LDA (z0C), Y
	STA z:z02
	INY
	LDA (z0C), Y
	TAY
	LDA oamcoord_lo_pointers, Y
	STA z:z0E
	LDA oamcoord_hi_pointers, Y
	STA z:z0F
	CLC
	LDA z:z0C
	ADC #$02
	STA z:z0C
	LDA z:z0D
	ADC #$00
	STA z:z0D
	LDX z:zsprites_pointer
	LDY #$00
	JMP (z08)

_oam_run_regular:
@loop:
	LDA (z0C), Y
	STA aoam_tiles, X
	LDA (z0E), Y
	CLC
	ADC z:z01
	STA aoam_y, X
	ROR
	EOR (z0E), Y
	PHP
	INY
	PLP
	BMI @skip
	LDA (z0E), Y
	CLC
	ADC z:z00
	STA aoam_x, X
	ROR
	EOR (z0E), Y
	BMI @skip
	LDA (z0C), Y
	ORA z:zoam_attributes
	STA aoam_attributes, X
	INX
	INX
	INX
	INX
	BEQ @max

@skip:
	INY
	DEC z:z02
	BPL @loop

@max:
	STX z:zsprites_pointer
	RTS

_oam_run_horizontal_reverse:
	LDA z:z00
	SEC
	SBC #$08
	STA z:z00
	BCC @quit

@loop:
	LDA (z0C), Y
	STA aoam_tiles, X
	LDA (z0E), Y
	CLC
	ADC z:z01
	STA aoam_y, X
	ROR
	EOR (z0E), Y
	INY
	BMI @skip
	LDA z:z00
	SEC
	SBC (z0E), Y
	STA aoam_x, X
	ROR
	EOR (z0E), Y
	BPL @skip
	LDA (z0C), Y
	EOR z:zoam_attributes
	STA aoam_attributes, X
	INX
	INX
	INX
	INX
	BEQ @max

@skip:
	INY
	DEC z:z02
	BPL @loop

@max:
	STX z:zsprites_pointer

@quit:
	RTS

_oam_run_vertical_reverse:
	LDA z:z01
	SEC
	SBC #$08
	STA z:z01
	BCC @quit

@loop:
	LDA (z0C), Y
	STA aoam_tiles, X
	LDA z:z01
	SEC
	SBC (z0E), Y
	STA aoam_y, X
	ROR
	EOR (z0E), Y
	ASL
	INY
	BCC @skip
	LDA z:z00
	CLC
	ADC (z0E), Y
	STA aoam_x, X
	ROR
	EOR (z0E), Y
	BMI @skip
	LDA (z0C), Y
	EOR z:zoam_attributes
	STA aoam_attributes, X
	INX
	INX
	INX
	INX
	BEQ @max

@skip:
	INY
	DEC z:z02
	BPL @loop

@max:
	STX z:zsprites_pointer

@quit:
	RTS

_oam_run_horizontal_vertical_reverse:
	LDA z:z00
	SEC
	SBC #$08
	STA z:z00
	BCC @quit
	LDA z:z01
	SEC
	SBC #$08
	STA z:z01
	BCC @quit

@loop:
	LDA (z0C), Y
	STA aoam_tiles, X
	LDA z:z01
	SEC
	SBC (z0E), Y
	STA aoam_y, X
	ROR
	EOR (z0E), Y
	ASL
	INY
	BCC @skip
	LDA z:z00
	SEC
	SBC (z0E), Y
	STA aoam_x, X
	ROR
	EOR (z0E), Y
	BPL @skip
	LDA (z0C), Y
	EOR z:zoam_attributes
	STA aoam_attributes, X
	INX
	INX
	INX
	INX
	BEQ @max

@skip:
	INY
	DEC z:z02
	BPL @loop

@max:
	STX z:zsprites_pointer

@quit:
	RTS
