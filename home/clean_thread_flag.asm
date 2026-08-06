_clean_thread_flag:
	LDA #$00
	STA a:zthread_flag, Y
	RTS
