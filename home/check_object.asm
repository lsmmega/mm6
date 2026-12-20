_check_object_index:
	LDX #$0D
	TYA

@loop:
	CMP aobject_index + $08, X
	BEQ _check_object_index_exist
	DEX
	BPL @loop

_check_object:
	LDX #$15

@loop:
	LDA aobject_id, X
	BEQ _check_object_not_exist
	DEX
	CPX #$08
	BCS @loop

_check_object_index_exist:
	SEC
	RTS

_check_object_not_exist:
	CLC
	RTS

_set_object:
	JSR _check_object
	BCS @exist
	callasm asm_object_set
	CLC

@exist:
	RTS
