; MEMFREE.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	sys.mac

.CODE

;------	Количество near свободной памяти
func	memfree,,,,public
	mov	AX, 0FFFFh
	sub	AX, cs:HeapTop
endf	<word>

END
