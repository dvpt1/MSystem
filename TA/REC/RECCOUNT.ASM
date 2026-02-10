; RECCOUNT.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	io.mac
include	math.mac
include	rec.e

.CODE

;------	Количество записей в файле
func	reccount,<near rec>,<SI>,,public
	mov	SI, rec
	fsize	<RCHANDLE>,<CX DX>
	pushf
	div32	<DX CX,0 RCSIZE>,<AX DX>
	popf
endf	<word>

END
