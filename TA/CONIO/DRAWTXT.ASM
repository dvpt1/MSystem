; DRAWTXT.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	conio.mac
include	mmacros.mac

.CODE

;------ Рисует текст, где {chr(255)Color} и db 0,0 - маркер конца
func	drawtxt,<byte left,byte top,near txt>,<SI,DI>,,public
	mov	SI, txt
	LoadAddress	<ES>,<CS:ScrnSegm>
	GetVideoOff	left,top,cs:ScrnCurX,DI
	sub	BX, BX
	repeat
	if$	<<<AL [SI]> e 255>>
	inc	SI
	setcolor <[SI]>
	else$
	if$	<AL e 0>
	sub	BX, BX
	sub	AX, AX	; DI+ScrnCurX*2
	mov	AL, cs:ScrnCurX
	shl	AX, 1	; *2
	add	DI, AX
	if$	<<<AH [SI+1]> e 0>>
	mov	AL, AH
	endif$
	else$
	mov	AH, cs:ScrnAttr
	mov	ES:[DI+BX], AX
	inc	BX
	inc	BX
	endif$
	endif$
	inc	SI
	until	<AL e 0>	; repeat Char = 0
endf

END
