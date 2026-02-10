; STRCAT.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Конкатенировать строки
func	strcat,<near dest,near src1,near src2>,<SI,DI>,,public
	mov	DI, dest
	mov	SI, src1
	repeat
	mov	AL, [SI]
	mov	[DI], AL
	inc	SI
	inc	DI
	until	<AL e NULL>
	dec	DI
	mov	SI, src2
	repeat
	mov	AL, [SI]
	mov	[DI], AL
	inc	SI
	inc	DI
	until	<AL e NULL>
endf

END
