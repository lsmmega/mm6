_callasm_wily_machine_6_phase_3_fade_in:
	LDA #$CC
	JSR _load_palette
	LDA #$00
	STA airq_ycoord_speed_fraction_2 + $08
	JSR $2000 | _wily_machine_6_phase_3_specific_fade_in
	JSR $2000 | _wily_machine_6_phase_3_specific_fade_in
	JSR $2000 | _wily_machine_6_phase_3_specific_fade_in
	JSR $2000 | _wily_machine_6_phase_3_specific_fade_in
	JMP _clear_thread_call_flag

_wily_machine_6_phase_3_specific_fade_in:
	LDX #$1F
	JSR _specific_fade_in
	LDX #$0B
	JSR _specific_fade_in
	JSR _specific_fade_in
	JSR _specific_fade_in
	thread_timer 5
	RTS
