; STRCMP.ASM
; 21.02.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Сравнить строки
func	strcmp,<near dest,near src>,<SI,DI>,,public
	mov	DI, dest
	mov	SI, src
	repeat
		mov	AL, [SI]
		if$	<AL ne [DI]>
			break
		endif$
		inc	SI
		inc	DI
	until	<AL e NULL>
endf

END
