_load_enemies:
	LDA objects_set_count, Y
	STA z:z00
	LDA objects_set_lo_pointer, Y
	STA z:zobjects_screen_pointer
	STA z:z08
	LDA objects_set_hi_pointer, Y
	STA z:zobjects_screen_pointer + 1
	STA z:z09
	JSR @addz0809addr
	LDA z:z08
	STA z:zobjects_screen_start_pointer
	LDA z:z09
	STA z:zobjects_screen_start_pointer + 1
	JSR @addz0809addr_withz00
	LDA z:z08
	STA z:zobjects_xcoord_pointer
	LDA z:z09
	STA z:zobjects_xcoord_pointer + 1
	JSR @addz0809addr
	LDA z:z08
	STA z:zobjects_xcoord_start_pointer
	LDA z:z09
	STA z:zobjects_xcoord_start_pointer + 1
	JSR @addz0809addr_withz00
	JSR @addz0809addr
	LDA z:z08
	STA z:zobjects_ycoord_pointer
	LDA z:z09
	STA z:zobjects_ycoord_pointer + 1
	JSR @addz0809addr_withz00
	JSR @addz0809addr
	LDA z:z08
	STA z:zobjects_set_pointer
	LDA z:z09
	STA z:zobjects_set_pointer + 1
	LDX #$16

@loop:
	LDA #$FF
	STA aobject_index, X
	LDA #$00
	STA aobject_pointer, X
	STA aobject_flag, X
	STA aobject_ycoord_high, X
	STA aobject_xcoord_high, X
	DEX
	BPL @loop
	LDA #$00
	STA anext_enemy_on_stage
	STA aprevious_enemy_on_stage
	RTS

@addz0809addr:
	LDA z:z08
	CLC
	ADC #$01
	STA z:z08
	LDA z:z09
	ADC #$00
	STA z:z09
	RTS

@addz0809addr_withz00:
	LDA z:z08
	CLC
	ADC z:z00
	STA z:z08
	LDA z:z09
	ADC #$00
	STA z:z09
	RTS
