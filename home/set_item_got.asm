_set_item_got:
	LDA aobject_index, X
	BMI @end
	AND #%00000111
	TAY
	LDA bits_anded_table, Y
	STA z:z00
	LDA aobject_index, X
	LSR
	LSR
	LSR
	TAY
	LDA aget_item_flags, Y
	ORA z:z00
	STA aget_item_flags, Y

@end:
	RTS
