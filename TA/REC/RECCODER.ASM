; RECCODER.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	rec.e

.CODE

;------	Шифpовальщик
func	reccoder,<near rec,near rcoder>,<SI>,,public
	mov	SI, rec
	mov	AX, RCCODER
	mov	DX, rcoder
	mov	RCCODER, DX
endf	<near>

END
