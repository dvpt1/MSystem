; RECCLOSE.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	sys.mac
include	io.mac
include	rec.e

.CODE

;------	Закрыть файл
func	recclose,<near rec>,<SI>,,public
	mov	SI, rec
	fclose	<RCHANDLE>
endf

END
