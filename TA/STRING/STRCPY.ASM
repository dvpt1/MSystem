; STRCPY.ASM
; 21.02.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Копировать строки
func	strcpy,<near dest,near src>,<SI,DI>,,public
	mov	SI, src
	mov	DI, dest
	repeat
	mov	AL, [SI]
	mov	[DI], AL
	inc	SI
	inc	DI
	until	<AL e NULL>
endf

END
