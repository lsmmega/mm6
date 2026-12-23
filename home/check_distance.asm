_check_distance:
	LDY #$00
	LDA #$00
	STA z:zbankswitch_index
	LDA z:z00
	BEQ @check_ycoord
	LDA aobject_xcoord_low, Y
	SEC
	SBC aobject_xcoord_low, X
	STA z:z08
	LDA aobject_xcoord_high, Y
	SBC aobject_xcoord_high, X
	STA z:z09
	BPL @on_right
	EOR #%11111111
	STA z:z09
	LDA z:z08
	EOR #%11111111
	STA z:z08
	INC z:z08
	BNE @on_right
	INC z:z09

@on_right:
	LDA z:z09
	BNE @skip
	LDA z:z08
	CMP z:z00
	BCC @check_ycoord
	BNE @skip

@check_ycoord:
	LDA z:z01
	BEQ @set_odd
	LDA aobject_ycoord_low, Y
	SEC
	SBC aobject_ycoord_low, X
	STA z:z08
	LDA aobject_ycoord_high, Y
	SBC aobject_ycoord_high, X
	STA z:z09
	BPL @on_bottom
	EOR #%11111111
	STA z:z09
	LDA z:z08
	EOR #%11111111
	STA z:z08
	INC z:z08
	BNE @on_bottom
	INC z:z09

@on_bottom:
	LDA z:z09
	BNE @skip
	LDA z:z08
	CMP z:z01
	BCC @set_odd
	BNE @skip

@set_odd:
	LDA #$01
	STA z:zbankswitch_index

@skip:
	RTS
