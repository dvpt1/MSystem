; GETCOLOR.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	conio.mac

.CODE
;------ Установки окна
func	getcolor,,,,public
endf	<byte	cs:ScrnAttr>

END
