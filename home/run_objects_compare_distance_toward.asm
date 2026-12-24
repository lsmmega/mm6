_run_objects_compare_distance_toward:
	LDY #$00
	JSR _set_objects_compare_distance_toward
	LDA z:zbankswitch_index
	SEC
	SBC aobject_toward, X
	AND #%00001111
	BEQ @equal
	CMP #$08
	BCC @l8
	DEC aobject_toward, X
	DEC aobject_toward, X

@l8:
	INC aobject_toward, X

@equal:
	LDA aobject_toward, X
	AND #%00001111
	STA aobject_toward, X
	RTS
