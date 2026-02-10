; FFLUSH.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------	Сбросить диск
func	fflush,,,,public
	mov	AH, 0Dh
	int	21h
endf

END
