; RECFILTE.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	rec.e

.CODE

;------	Фильтp
func	recfilter,<near rec,near rfilter>,<SI>,,public
	mov	SI, rec
	mov	AX, RCFILTER
	mov	DX, rfilter
	mov	RCFILTER, DX
endf	<near>

END
