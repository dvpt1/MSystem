; BTOSB.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------	Преобразует byte в string bin
func	btosb,<byte val,near string>,,,public
	mov	AL, val
	mov	BX, string
	do	8
	xor	AH, AH
	shl	AX, 1
	add	AH, '0'
	mov	[BX], AH
	inc	BX
	enddo
	mov	byte ptr [BX], 0
endf

END
