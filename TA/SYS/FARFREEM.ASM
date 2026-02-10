; FARFREEMEM.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------	Освободить far память в куче
func	farfreemem,<far memory>,,,public
	les	AX, memory
	mov	AH, 49h
	int	21h
endf

END
