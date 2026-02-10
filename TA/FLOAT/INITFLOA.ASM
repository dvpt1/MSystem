; INITFLOAT.ASM
; Автор: Конюхов Д.Л.
.MODEL SMALL
include	msystem.mac
.CODE
COMMON	<word	FLAGS87		0>
	dw	0
;------ Инициализирует вещественную математику
func	initfloat,,,,public
	FINIT
	FWAIT
endf
END
