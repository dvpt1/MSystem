; STOB.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------	Преобразует string в byte
func	stob,<near string>,<SI>,,public
	mov	SI, string
	xor	AX, AX
	xor	BX, BX
	while	<<<BL [SI]> ne NULL>>
		if$	<BL ne ' '>
			sub	BL, '0'
			mov	DL, 10
			mul	DL
			add	AL, BL
		endif$
		inc	SI
	endwh
endf	<byte>

END
