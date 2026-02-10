; COPYSCR.ASM
; 12.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	conio.mac
include	mmacros.mac

.CODE

;------ Копирует экран
func	copyscr,<byte left,byte top,byte right,byte bottom,byte destleft,byte desttop>,<DS,SI,DI>,2,public
	len	EQU	[BP]-2
	mov	CL, left
	add	CL, cs:ScrnMinX
	mov	left, CL
	mov	CH, top
	add	CH, cs:ScrnMinY
	mov	top, CH
	mov	DL, right
	add	DL, cs:ScrnMinX
	mov	right, DL
	mov	DH, bottom
	add	DH, cs:ScrnMinY
	mov	bottom, DH
	mov	CL, destleft
	add	CL, cs:ScrnMinX
	mov	destleft, CL
	mov	CH, desttop
	add	CH, cs:ScrnMinY
	mov	desttop, CH
	xor	AX, AX
	mov	AL, right
	sub	AL, left
	inc	AL
	mov	len, AX
	mov	AX,cs:ScrnSegm
	mov	DS, AX
	mov	ES, AX
	if$	<<<BL desttop> be top and>,<<AL destleft> be left>>
		cld
		for	BH, top, bottom
			GetVideoOff	left,BH,cs:ScrnCurX,SI
			GetVideoOff	destleft,BL,cs:ScrnCurX,DI
			mov	CX, len
			rep	movsw
			inc	BL
		endfor
	else$
		std
		for	BH, bottom, top,,,revers
			GetVideoOff	right,BH,cs:ScrnCurX,SI
			GetVideoOff	destleft,BL,cs:ScrnCurX,DI
			mov	CX, len
			rep	movsw
			dec	BL
		endfor
	endif$
endf

END
