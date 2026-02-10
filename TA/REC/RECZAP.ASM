; RECZAP.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	sys.mac
include	io.mac
include	rec.e

.CODE

;------	Очистить файл
func	reczap,<near rec>,<SI>,,public
	mov	SI, rec
	fgobof	<RCHANDLE>
	ftrunc	<RCHANDLE>
endf

END
