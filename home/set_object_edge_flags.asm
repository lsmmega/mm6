_set_object_edge_flags:
	LDA aobject_ycoord_low, X
	CMP #$F8
	BCS @oob
	LDA aobject_ycoord_high, X
	BNE @oob
	LDA aobject_xcoord_low, X
	SEC
	SBC z:zscreen_xcoord_low
	TAY
	LDA aobject_xcoord_high, X
	SBC z:zscreen_xcoord_high
	BNE @oob
	CPY #$04
	BCC @oob
	CLC
	RTS

@oob:
	SEC
	RTS
