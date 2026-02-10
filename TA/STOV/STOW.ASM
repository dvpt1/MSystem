; STOW.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------	Преобразует string в word
func	stow,<near string>,<SI>,,public
	mov	SI, string
	xor	AX, AX
	xor	BX, BX
	while	<<<BL [SI]> ne NULL>>
		if$	<BL ne ' '>
			sub	BL, '0'
			mov	DX, 10
			mul	DX
			add	AX, BX
		endif$
		inc	SI
	endwh
endf	<word>

END
