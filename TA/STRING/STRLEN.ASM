; STRLEN.ASM
; 21.02.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Длина строки
func	strlen,<near src>,<SI>,,public
	mov	SI, src
	while	<<<AL [SI]> ne NULL>>
		inc	SI
	endwh
	sub	SI, src
endf	<word	SI>

END
