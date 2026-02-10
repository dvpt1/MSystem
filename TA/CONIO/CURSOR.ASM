; CURSOR.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	conio.mac
include	mbios.mac

.CODE

;------ Читать/установить тип курсора
func	cursor,<CX cursor_type>,<SI>,,public
	mov	SI, CX
	getcursorshape	<cs:ScrnPage>,<CX>
	xchg	SI, CX
	if$	<CX ne 0>
	 setcursorshape	<CX>
	endif$
endf	<word	SI>

END
