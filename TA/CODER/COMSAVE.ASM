; COMSAVE.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	sys.mac
include	io.mac

lenpath	= 80

.CODE

;------	Писать запись в COM файл
func	comsave,<near buf,word lenbuf>,<SI>,,public
	getmem	<lenpath>,<SI>
	pathexec <* SI>
	fopen	<* SI,F_WRITE>,<BX>
	mov	DX, buf
	sub	DX, 256
	fseek	<BX,0 DX>
	fwrite	<BX,* buf,lenbuf>
	fclose	<BX>
	freemem	<* SI>
endf

END
