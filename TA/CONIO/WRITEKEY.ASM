; WRITEKEY.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mbios.mac

.CODE

;------ Писать символ в клавиатуру
func	writekey,<CL Char,CH Scan>,,,public
	kbdwrite <CL,CH>
endf

END
