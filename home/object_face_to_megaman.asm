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

_squidon_missile_toward_frameset:
	ASL
	ASL
	ASL
	STA z:z00
	LDA aobject_toward, X
	AND #%00000111
	ORA z:z00
	TAY
	LDA @toward_frameset_table, Y
	TAY
	JMP _frameset

@toward_frameset_table:
	.BYTE $49, $49, $4A, $4A, $4B, $4B, $4A, $4A
