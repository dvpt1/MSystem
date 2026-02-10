; GETMEM.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	sys.mac

.CODE

;------	Выделить память из кучи
func	getmem,<word lenbyte>,,,public
	mov	AX, cs:HeapTop
	mov	DX, AX
	add	DX, lenbyte
	mov	cs:HeapTop, DX
endf	<near>

END
