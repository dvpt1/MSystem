; STRINS.ASM
; 21.02.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Вставка символа в строку с позиции
func	strins,<DL char,near src,CX pos>,<SI>,,public
	mov	SI, src
	mov	AX, 1
	while	<<<BL [SI]> ne NULL and>,AX b pos>
		inc	SI
		inc	AX
	endwh
	if$	<AX e pos>
		repeat
			mov	AL, [SI]
			mov	[SI], char
			mov	char, AL
			inc	SI
		until	<char e NULL>
		mov	[SI], char
	endif$
endf

END
