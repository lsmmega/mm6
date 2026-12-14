_sprites:
	LDA #$00
	STA z:zsprites_pointer
	LDA z:znmi_frame
	AND #%00000001
	BEQ @even
	JSR _draw_sprites_common
	LDA z:zsprites_pointer
	LSR
	BCS @quit
	JSR _draw_bar
	JMP @quit

@even:
	JSR _draw_bar
	JSR _draw_sprites_common

@quit:
	RTS
