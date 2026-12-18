_show_all_regular_clear_flash:
	LDX #$04

@loop:
	track_queue track_lighting
	LDA #pale_gray
	STA acurrent_background_palette + $10
	INC z:zfade_in_out_flag
	thread_timer 2
	LDA #black
	STA acurrent_background_palette + $10
	INC z:zfade_in_out_flag
	thread_timer 2
	DEX
	BNE @loop
	RTS
