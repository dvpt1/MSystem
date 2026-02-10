; RECOPEN.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	sys.mac
include	io.mac
include	rec.e

.CODE

;------	Открыть файл
func	recopen,<near rec,near path,word rsize>,<SI>,,public
	mov	SI, rec
	faccess	<* path>,<RCHANDLE>
	mov	AX, rsize
	mov	RCSIZE, AX
endf

END
