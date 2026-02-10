; FREEMEM.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	sys.mac

.CODE

;------	Освободить память в куче
func	freemem,<near pointer>,,,public
	mov	AX, pointer
	mov	cs:HeapTop, AX
endf

END
