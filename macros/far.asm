.MACRO thread_call b
	LDX #b
	JSR _thread_call
.ENDMACRO
