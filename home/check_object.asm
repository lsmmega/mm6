_check_object:
	LDX #$15

@loop:
	LDA aobject_id, X
	BEQ @not_exist
	DEX
	CPX #$08
	BCS @loop
	SEC
	RTS

@not_exist:
	CLC
	RTS

_set_object:
	JSR _check_object
	BCS @exist
	callasm asm_object_set
	CLC

@exist:
	RTS
