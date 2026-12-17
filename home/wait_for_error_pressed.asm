_wait_for_error_pressed:
@loop:
	JSR _thread_wait
	LDA z:zjoy1_pressed_bits
	AND #start_button | a_button
	BEQ @loop
	RTS
