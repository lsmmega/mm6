_set_fade_out_palette:
	LDX #$1F

@loop:
	LDA acurrent_background_palette, X
	STA abackground_palette_set, X
	DEX
	BPL @loop
	RTS

_set_fade_in_palette:
	LDX #$1F

@loop:
	LDA abackground_palette_set, X
	STA acurrent_background_palette, X
	DEX
	BPL @loop
	INC z:zfade_in_out_flag
	RTS
