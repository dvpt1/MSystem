; RECGOTO.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	io.mac
include	math.mac
include	rec.e

.CODE

;------	Спозицианировать на указанную запись в файле
func	recgoto,<near rec,word rpos>,<SI>,,public
	mov	SI, rec
	if$	<<<DX rpos> ne 0>>
	 dec	DX
	 mul32	<0 DX,0 RCSIZE>,<AX DX>
	else$
	 xor	AX, AX
	endif$
	fseek	<RCHANDLE,DX AX>,<CX DX>
	pushf
	if$	<DX ne 0 or,CX ne 0>
	 div32	<DX CX,0 RCSIZE>,<AX DX>
	 inc	AX
	endif$
	popf
endf	<word>

END
