; FLAGSKEY.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mbios.mac

.CODE

;------ Читать флаги клавиатуры
func	flagskey,,,,public
	kbdflags ,<AL>
endf	<byte>

END
