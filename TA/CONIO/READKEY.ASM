; READKEY.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mbios.mac

.CODE

;------ Читать символ с клавиатуры
func	readkey,,,,public
	kbdread	,<AL,AH>
endf	<AL AL,AH AH>

END
