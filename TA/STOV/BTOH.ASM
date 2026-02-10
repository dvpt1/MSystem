; BTOH.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------	Преобразует byte в hex
func	btoh,<AL byt>,,,public
	add	AL, '0'
	if$	<AL a '9'>
		add	AL, 'A'-('9'+1)
	endif$
endf	<byte>

END
