_frameset:
	LDA #$FE
	STA aobject_frameset_process, X
	LDA aobject_frameset_bank, X
	JSR _push_bankswitch
	CLC
	ADC #$01
	JSR _lower_bankswitch
	LDA oam_frameset_lo_pointers, Y
	STA aobject_frameset_lo_pointer, X
	STA z:z08
	LDA oam_frameset_hi_pointers, Y
	STA aobject_frameset_hi_pointer, X
	STA z:z09
	LDY #$00
	LDA aobject_flag, X
	AND #~objects_invisible
	STA aobject_flag, X
	LDA (z08), Y
	AND #%01111111
	STA aobject_frameset_length, X
	LDA #$01
	STA aobject_frameset_timer, X
	JSR _pull_bankswitch
	RTS
