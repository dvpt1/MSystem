; DOSERROR.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mmacros.mac
include	sys.mac
include	error.mac

.CODE

;------ Мой обработчик ошибок
func	vectors,,,,public
	setvect	<23h,@ cs:_int_23h>
	setvect	<24h,@ cs:_int_24h>
endf

fint	_int_23h
endi	<iret>

fint	_int_24h
	add	SP, 6		; IP, CS, FLAGS
	pop	AX
	if$	<AH ae 38h>
	 doserror ,<AX>
	else$
	 mov	AX, 0FFFFh
	endif$
	pop_regs <BX,CX,DX,SI,DI,BP,DS,ES>
	STC_FALSE
endi	<ret	2>

END
