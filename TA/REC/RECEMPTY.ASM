; RECEMPTY.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	rec.e

.CODE

;------	Чистая запись
func	recempty,<near rec,near rempty>,<SI>,,public
	mov	SI, rec
	mov	AX, RCEMPTY
	mov	DX, rempty
	mov	RCEMPTY, DX
	if$	<DX ne NIL>
	 push	AX
	 call	DX
	 pop	AX
	endif$
endf	<near>

END
