; STRLOW.ASM
; 21.02.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include string.mac

.CODE

;------ Заглавные символы в прописные
func	strlow,<near src>,,,public
	mov	BX, src
	repeat
	 chrlow	<[BX]>,<[BX]>
	 inc	BX
	until	<AL e NULL>
endf

END
