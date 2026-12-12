_all_fade_in:
	PHA

@loop:
	INC z:zfade_in_out_flag
	LDA #$04
	JSR _thread_timer_set
	LDA z:zfade_in_out_rate
	CLC
	ADC #$10
	STA z:zfade_in_out_rate
	CMP #$50
	BCC @loop
	LDA #$00
	STA z:zppu_mask
	STA PPU_MASK
	PLA
	RTS

_specific_fade_in:
	LDY #$03

@loop:
	LDA acurrent_background_palette, X
	SEC
	SBC #$10
	BPL @not_black
	LDA #black

@not_black:
	STA acurrent_background_palette, X
	DEX
	DEY
	BPL @loop
	LDA #$01
	STA z:zfade_in_out_flag
	RTS

_specific_fade_out:
	LDY #$03

@loop:
	LDA abackground_palette_set, X
	SEC
	SBC z:zfade_in_out_rate + 1
	BPL @not_black
	LDA #black

@not_black:
	STA acurrent_background_palette, X
	DEX
	DEY
	BPL @loop
	LDA #$01
	STA z:zfade_in_out_flag
	RTS

_all_fade_out:
	PHA
	LDA #background_leftmost_enable | sprites_leftmost_enable | background_enable | sprite_enable
	STA z:zppu_mask

@loop:
	INC z:zfade_in_out_flag
	LDA #$04
	JSR _thread_timer_set
	LDA z:zfade_in_out_rate
	SEC
	SBC #$10
	STA z:zfade_in_out_rate
	BPL @loop
	LDA #$00
	STA z:zfade_in_out_rate
	PLA
	RTS
