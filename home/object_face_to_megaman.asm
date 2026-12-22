_check_object_face_to_megaman:
	LDY #$00
	LDA #$0C
	STA z:zbankswitch_index
	LDA aobject_xcoord_low, Y
	CMP aobject_xcoord_low, X
	LDA aobject_xcoord_high, Y
	SBC aobject_xcoord_high, X
	BMI @face_left
	LDA #$04
	STA z:zbankswitch_index

@face_left:
	RTS

object_toward_table:
	.BYTE objects_horizontal_regular | objects_vertical_regular
	.BYTE objects_horizontal_reverse | objects_vertical_regular
	.BYTE objects_horizontal_reverse | objects_vertical_regular
	.BYTE objects_horizontal_reverse | objects_vertical_regular
	.BYTE objects_horizontal_reverse | objects_vertical_regular
	.BYTE objects_horizontal_reverse | objects_vertical_regular
	.BYTE objects_horizontal_reverse | objects_vertical_reverse
	.BYTE objects_horizontal_reverse | objects_vertical_reverse
	.BYTE objects_horizontal_reverse | objects_vertical_reverse
	.BYTE objects_horizontal_regular | objects_vertical_reverse
	.BYTE objects_horizontal_regular | objects_vertical_reverse
	.BYTE objects_horizontal_regular | objects_vertical_reverse
	.BYTE objects_horizontal_regular | objects_vertical_regular
	.BYTE objects_horizontal_regular | objects_vertical_regular
	.BYTE objects_horizontal_regular | objects_vertical_regular
	.BYTE objects_horizontal_regular | objects_vertical_regular

_set_object_toward:
	LDA aobject_toward, X
	TAY
	LDA aobject_flag, X
	AND #~(objects_horizontal_reverse | objects_vertical_reverse)
	ORA object_toward_table, Y
	STA aobject_flag, X
	RTS
