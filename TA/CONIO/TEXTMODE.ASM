; TEXTMODE.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	conio.mac

.CODE

;------ Устанавливает режим экрана
func	textmode,<AL Mode>,,,public
	mov	AH, 00h
	int	10h
	initcon
endf

END
