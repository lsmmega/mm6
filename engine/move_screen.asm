_asm_move_screen:
	LDA z:zscreen_xcoord_low
	CLC
	ADC #$FE
	STA z:z02
	LDA z:zscreen_xcoord_high
	ADC #$00
	STA z:z03
	LDA z:zscreen_xcoord_low
	CLC
	ADC #$08
	STA z:z00
	LDA z:zscreen_xcoord_high
	ADC #$00
	STA z:z01
	LDA z:zscroll_forward_reverse_flags
	AND #%00000001
	BEQ _move_screen_reverse

@loop_1:
	LDY anext_enemy_on_stage
	LDA z:z03
	CMP (zobjects_screen_start_pointer), Y
	BCC @not_arrived_1
	BNE @arrived_1
	LDA z:z02
	CMP (zobjects_xcoord_start_pointer), Y
	BCC @not_arrived_1

@arrived_1:
	JSR _check_get_item_flags
	INC anext_enemy_on_stage
	BNE @loop_1

@not_arrived_1:
	LDY aprevious_enemy_on_stage

@loop_2:
	LDA z:z01
	CMP (zobjects_screen_start_pointer), Y
	BCC @not_arrived_2
	BNE @arrived_2
	LDA z:z00
	CMP (zobjects_xcoord_start_pointer), Y
	BCC @not_arrived_2

@arrived_2:
	INY
	BNE @loop_2

@not_arrived_2:
	STY aprevious_enemy_on_stage
	RTS

_move_screen_reverse:
@loop_1:
	LDY aprevious_enemy_on_stage
	BEQ @not_arrived_1
	LDA (zobjects_screen_pointer), Y
	CMP z:z01
	BCC @not_arrived_1
	BNE @arrived_1
	LDA (zobjects_xcoord_pointer), Y
	CMP z:z00
	BCC @not_arrived_1

@arrived_1:
	DEY
	JSR _check_get_item_flags
	DEC aprevious_enemy_on_stage
	BNE @loop_1

@not_arrived_1:
	LDY anext_enemy_on_stage
	BEQ @not_arrived_2

@loop_2:
	LDA (zobjects_screen_pointer), Y
	CMP z:z03
	BCC @not_arrived_2
	BNE @arrived_2
	LDA (zobjects_xcoord_pointer), Y
	CMP z:z02
	BCC @not_arrived_2

@arrived_2:
	DEY
	BNE @loop_2

@not_arrived_2:
	STY anext_enemy_on_stage
	RTS

_check_get_item_flags:
	TYA
	AND #%00000111
	TAX
	LDA bits_anded_table, X
	STA z:z08
	TYA
	LSR
	LSR
	LSR
	TAX
	LDA aget_item_flags, X
	AND z:z08
	BNE @skip
	LDX #$16
	LDA (zobjects_set_pointer), Y
	CMP #$80
	BEQ @scrolling
	JSR _check_object_index
	BCS @skip

@scrolling:
	LDA (zobjects_screen_start_pointer), Y
	STA aobject_xcoord_high, X
	LDA #$00
	STA aobject_ycoord_high, X
	LDA (zobjects_xcoord_start_pointer), Y
	STA aobject_xcoord_low, X
	LDA (zobjects_ycoord_pointer), Y
	STA aobject_ycoord_low, X
	TYA
	STA aobject_index, X
	LDA (zobjects_set_pointer), Y
	STA aobject_id, X
	TAY
	JSR _asm_object_set
	LDA #$00
	STA aobject_ycoord_high, X

@skip:
	RTS
