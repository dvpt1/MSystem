; RELEASE.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	sys.mac

.CODE

;------	Перевыделить память из кучи
func	release,<near pointer,word lenbyte>,,,public
	mov	AX, pointer
	add	AX, lenbyte
	mov	cs:HeapTop, AX
endf

END
