; FCLOSE.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------	Закрыть файл
func	fclose,<BX handle>,,,public
	mov	AH, 3Eh
	int	21h
endf

END
