_password:
	track_queue track_password
	JSR _load_password_common
	callasmxy asm_object_set, objects_gorilla_tank_object_1, $00
	TXA
	STA airq_ycoord_speed_fraction_1
	STA airq_ycoord_speed_1

_password_mainloop:
	LDX #$00
	LDY #$A7
	JSR _frameset
	LDY airq_ycoord_speed_fraction_1
	LDA password_cursor_xcoord_table, Y
	STA aobject_xcoord_low
	LDY airq_ycoord_speed_1
	LDA password_cursor_ycoord_table, Y
	STA aobject_ycoord_low
	JSR _draw_sprites

@wait_input:
	JSR _draw_sprites
	JSR _thread_wait
	LDA z:zjoy1_pressed_bits
	BEQ @wait_input
	BIT bittest4
	BNE _password_end
	BIT bittest7
	BEQ @a_button_not_pressed
	JSR _set_password_cursor_ycoord_offset
	LDA adraw_screen_attributes, Y
	BEQ @not_set
	AND #%01111111
	TAX
	LDA #$00
	STA adraw_screen_attributes, Y

@max:
	LDA #$00
	STA aobject_id, X
	JMP _password_mainloop

@not_set:
	LDY #$01
	JSR _set_object
	BCS _password_mainloop
	CPX #$10
	BEQ @max
	LDY #$9D
	JSR _frameset
	LDA aobject_xcoord_low
	STA aobject_xcoord_low, X
	LDA aobject_ycoord_low
	STA aobject_ycoord_low, X
	JSR _set_password_cursor_ycoord_offset
	TXA
	ORA #$80
	STA adraw_screen_attributes, Y
	JMP _password_mainloop

@a_button_not_pressed:
	AND #right_button | left_button
	TAY
	LDA adc_sbc_1_common, Y
	CLC
	ADC airq_ycoord_speed_fraction_1
	AND #%00000111
	TAY
	LDA password_cursor_x_row, Y
	CMP #$06
	BEQ _password_end
	STA airq_ycoord_speed_fraction_1
	LDA z:zjoy1_pressed_bits
	AND #down_button | up_button
	LSR
	LSR
	TAY
	LDA adc_sbc_1_common, Y
	CLC
	ADC airq_ycoord_speed_1
	AND #%00000111
	TAY
	LDA password_cursor_y_row, Y
	STA airq_ycoord_speed_1
	JMP _password_mainloop

_password_quit:
	RTS

_password_end:
	LDA #$5B
	STA aobject_ycoord_low
	LDA #$D4
	STA aobject_xcoord_low
	LDX #$00
	LDY #$A8
	JSR _frameset

@loop:
	JSR _draw_sprites
	JSR _thread_wait
	LDA z:zjoy1_pressed_bits
	AND #start_button | a_button
	BNE _check_password
	LDA z:zjoy1_pressed_bits
	AND #right_button | left_button
	BEQ @loop
	LDY #$00
	AND #left_button
	BEQ @right
	LDY #$05

@right:
	STY airq_ycoord_speed_fraction_1
	JMP _password_mainloop

_set_password_cursor_ycoord_offset:
	LDY airq_ycoord_speed_1
	LDA airq_ycoord_speed_fraction_1
	CLC
	ADC password_cursor_ycoord_offset, Y
	TAY
	RTS

_calc_password_to_coord:
	LDA #$00
	STA airq_ycoord_speed_1
	TYA

@n6:
	CMP #$06
	BCC @l6
	INC airq_ycoord_speed_1
	SBC #$06
	BNE @n6

@l6:
	STA airq_ycoord_speed_fraction_1
	RTS

_check_password:
	LDA #$FF
	STA agame_progress
	STA agame_progress + 1
	STA agame_progress + 2
	STA agame_progress + 3
	LDA #$00
	STA z:z00
	STA aenergy_balancer_flag
	LDA adraw_screen_attributes + $1C
	ASL
	ROL z:z00
	LDA adraw_screen_attributes + $1D
	ASL
	ROL z:z00
	LDA adraw_screen_attributes + $22
	ASL
	ROL z:z00
	LDA adraw_screen_attributes + $23
	ASL
	ROL z:z00
	LDY z:z00
	LDA password_energy_balancer_index_table, Y
	BMI @error
	TAY
	LDA password_set_energy_balancer_flag_table, Y
	STA aenergy_balancer_flag
	LDA use_password_table_with_energy_balancer_index, Y
	PHA
	CLC
	ADC #<password_oam_to_ram_index_table
	STA z:z08
	LDA #>password_oam_to_ram_index_table
	ADC #$00
	STA z:z09
	PLA
	CLC
	ADC #<password_clear_flag_table
	STA z:z0A
	LDA #>password_clear_flag_table
	ADC #$00
	STA z:z0B
	LDY #$23

@loop_1:
	LDA adraw_screen_attributes, Y
	BEQ @not_set
	LDA (z08), Y
	BMI @not_set
	TAX
	LDA agame_progress, X
	BPL @error
	LDA (z0A), Y
	STA agame_progress, X

@not_set:
	DEY
	BPL @loop_1
	LDA agame_progress
	ORA agame_progress + 1
	ORA agame_progress + 2
	ORA agame_progress + 3
	BMI @error
	LDY #$03

@loop_2:
	LDA agame_progress, Y
	AND #%00000100
	LSR
	ORA agame_progress, Y
	STA agame_progress, Y
	DEY
	BPL @loop_2
	JMP _password_quit

@error:
	track_queue track_error
	callasma asm_screen_set, $16
	JSR _wait_for_error_pressed
	callasma asm_screen_set, $17
	JMP _password_end

_show_password:
	LDA z:znmi_frame
	AND #%00000010
	ORA aenergy_balancer_flag
	PHA
	TAY
	LDA use_password_table_with_energy_balancer_index, Y
	PHA
	CLC
	ADC #<password_oam_to_ram_index_table
	STA z:z0C
	LDA #>password_oam_to_ram_index_table
	ADC #$00
	STA z:z0D
	PLA
	CLC
	ADC #<password_clear_flag_table
	STA z:z0E
	LDA #>password_clear_flag_table
	ADC #$00
	STA z:z0F
	LDY #$01
	JSR _set_object
	LDY #$9D
	JSR _frameset
	PLA
	TAY
	LDA show_password_set_energy_balancer_xcoord_table, Y
	STA aobject_xcoord_low, X
	LDA show_password_set_energy_balancer_ycoord_table, Y
	STA aobject_ycoord_low, X
	LDX #$03

@loop:
	LDY #$24

@nz_2:
	TXA

@nz_1:
	DEY
	CMP (z0C), Y
	BNE @nz_1
	LDA agame_progress, X
	CMP (z0E), Y
	BNE @nz_2
	JSR _calc_password_to_coord
	TXA
	PHA
	LDY #$01
	JSR _set_object
	LDY #$9D
	JSR _frameset
	LDY airq_ycoord_speed_fraction_1
	LDA password_cursor_xcoord_table, Y
	STA aobject_xcoord_low, X
	LDY airq_ycoord_speed_1
	LDA password_cursor_ycoord_table, Y
	STA aobject_ycoord_low, X
	PLA
	TAX
	DEX
	BPL @loop
	RTS
