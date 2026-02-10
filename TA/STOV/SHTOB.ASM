; SHTOB.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------	Преобразует string hex в byte
func	shtob,<near string>,<SI>,,public
	mov	SI, string
	xor	AL, AL
	mov	CL, 4
	while	<<<DL [SI]> ne NULL>>
		if$	<DL ne ' '>
			sub	DL, '0'
			if$	<DL a 9>
				sub	DL, 'A'-('9'+1)
			endif$
			shl	AL, CL
			add	AL, DL
		endif$
		inc	SI
	endwh
endf	<byte>

END
