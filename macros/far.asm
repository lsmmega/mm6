.MACRO thread_call b
	LDX #b
	JSR _thread_call
.ENDMACRO

.MACRO thread_jmp b
	LDX #b
	JMP _thread_call
.ENDMACRO

.MACRO callasma b, c
	LDA #c
	JSR _jmp_function
	.BYTE b
.ENDMACRO

.MACRO callasm b
	JSR _jmp_function
	.BYTE b
.ENDMACRO

.MACRO callasmy b, c
	LDY #c
	JSR _jmp_function
	.BYTE b
.ENDMACRO

.MACRO callasmxy b, c, d
	LDX #d
	LDY #c
	JSR _jmp_function
	.BYTE b
.ENDMACRO

.MACRO callasmyx b, c, d
	LDY #c
	LDX #d
	JSR _jmp_function
	.BYTE b
.ENDMACRO
