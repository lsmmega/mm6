_object_moving:
	LDA #$00
	STA z:zobject_xcoord_speed_low
	STA z:zobject_ycoord_speed_low

_object_moving_without_reset_xycoord_speed_low:
	LDX z:zcurrent_objects_index_handle

_object_moving_without_index_handle:
	LDA z:zobject_xcoord_speed_low
	CLC
	ADC aobject_xcoord_fraction, X
	STA aobject_xcoord_fraction, X
	LDA z:zobject_xcoord_speed_high
	BPL @move_right
	DEC aobject_xcoord_high, X

@move_right:
	ADC aobject_xcoord_low, X
	STA aobject_xcoord_low, X
	LDA aobject_xcoord_high, X
	ADC #$00
	STA aobject_xcoord_high, X
	LDA z:zobject_ycoord_speed_low
	CLC
	ADC aobject_ycoord_fraction, X
	STA aobject_ycoord_fraction, X
	LDA z:zobject_ycoord_speed_high
	BPL @move_down
	DEC aobject_ycoord_high, X

@move_down:
	ADC aobject_ycoord_low, X
	STA aobject_ycoord_low, X
	LDA aobject_ycoord_high, X
	ADC #$00
	STA aobject_ycoord_high, X
	RTS
