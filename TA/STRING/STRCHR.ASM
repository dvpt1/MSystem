; STRCHR.ASM
; 21.02.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Найти вхождение символа в ASCIIZ строку
func	strchr,<DL char,near src>,<SI>,,public
	mov	SI, src
	repeat
		mov	DH, [SI]
		inc	SI
	until	<DH e char OR,DH e NULL>
	if$	<DH e char>
		sub	SI, src
		mov	AX, SI
	else$
		xor	AX, AX
	endif$
endf	<word>

END
