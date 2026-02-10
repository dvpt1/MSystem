; SBTOB.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------	Преобразует string bin в byte
func	sbtob,<near string>,,,public
	mov	BX, string
	add	BX, 8
	xor	AL, AL
	do	8
	dec	BX
	mov	AH, [BX]
	sub	AH, '0'
	shr	AX, 1
	enddo
endf	<byte>

END
