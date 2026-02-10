; DOSERROR.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Возвращает расширенную ошибку DOS
func	doserror,,<DS,ES,SI,DI>,,public
	xor	BX, BX
	mov	AH, 59h
	int	21h
endf	<word>

END
