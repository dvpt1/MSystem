; RECRECNO.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	io.mac
include	math.mac
include	rec.e

.CODE

;------	Текущая запись в файле
func	recrecno,<near rec>,<SI>,,public
	mov	SI, rec
	frecno	<RCHANDLE>,<CX DX>
	pushf
	if$	<DX ne 0 or,CX ne 0>
	 div32	<DX CX,0 RCSIZE>,<AX DX>
	 inc	AX
	else$
	 fsize	<BX>,<AX DX>
	 if$	<AX ne 0>
	  mov	AX, 1
	 endif$
	endif$
	popf
endf	<word>

END
