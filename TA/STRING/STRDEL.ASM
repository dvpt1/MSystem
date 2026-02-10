; STRDEL.ASM
; 21.02.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Удаление подстроки из строки
func	strdel,<near src,DX pos,CX count>,<SI,DI>,,public
	mov	SI, src
	mov	AX, 1
	while	<<<BL [SI]> ne NULL and>,AX b pos>
		inc	SI
		inc	AX
	endwh
	if$	<BL ne NULL>
		mov	DI, SI
		add	DX, CX	; pos=pos+count
		while	<<<BL [SI]> ne NULL and>,AX b pos>
			inc	SI
			inc	AX
		endwh
		repeat
			mov	AL, [SI]
			mov	[DI], AL
			inc	SI
			inc	DI
		until	<AL e NULL>
	endif$
endf

END
