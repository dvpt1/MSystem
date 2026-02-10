; SHTOW.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------	Преобразует string hex в word
func	shtow,<near string>,<SI>,,public
	mov	SI, string
	xor	AX, AX
	xor	DX, DX
	mov	CL, 4
	while	<<<DL [SI]> ne NULL>>
		if$	<DL ne ' '>
			sub	DL, '0'
			if$	<DL a 9>
				sub	DL, 'A'-('9'+1)
			endif$
			shl	AX, CL
			add	AX, DX
		endif$
		inc	SI
	endwh
endf	<word>

END
