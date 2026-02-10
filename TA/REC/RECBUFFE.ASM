; RECBUFFE.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	rec.e

.CODE

;------	Буффеp
func	recbuffer,<near rec,near rbuffer>,<SI>,,public
	mov	SI, rec
	mov	AX, RCBUFFER
	mov	DX, rbuffer
	mov	RCBUFFER, DX
endf	<near>

END
