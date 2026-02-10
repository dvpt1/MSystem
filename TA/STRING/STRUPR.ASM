; STRUPR.ASM
; 21.02.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include string.mac

.CODE

;------ Прописные символы в заглавные
func	strupr,<near src>,,,public
	mov	BX, src
	repeat
	 chrupr	<[BX]>,<[BX]>
	 inc	BX
	until	<AL e NULL>
endf

END
