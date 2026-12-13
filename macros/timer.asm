.MACRO thread_timer b
	LDA #b
	JSR _thread_timer_set
.ENDMACRO
