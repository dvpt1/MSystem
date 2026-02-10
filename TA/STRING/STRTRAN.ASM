; STRTRAN.ASM
; 21.02.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Удалить из строки все символы - char
func	strtran,<near dest,near src,byte char>,<SI,DI>,,public
	mov	DI, dest
	mov	SI, src
	repeat
	mov	AL, [SI]
	if$	<AL ne char>
	mov	[DI], AL
	inc	DI
	endif$
	inc	SI
	until	<AL e NULL>
endf

END
