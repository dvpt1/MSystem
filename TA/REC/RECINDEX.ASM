; RECINDEX.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	rec.e

.CODE

;------	Индекс соpтиpовки
func	recindex,<near rec,near rindex>,<SI>,,public
	mov	SI, rec
	mov	AX, RCINDEX
	mov	DX, rindex
	mov	RCINDEX, DX
endf	<near>

END
