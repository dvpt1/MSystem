; SBTOW.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	stov.mac

.CODE

;------	Преобразует string bin в word
func	sbtow,<near string>,,,public
	mov	DX, string
	sbtob	<* DX>,<AH>
	push	AX
	add	DX, 8
	sbtob	<* DX>,<CL>
	pop	AX
	mov	AL, CL
endf	<word>

END
