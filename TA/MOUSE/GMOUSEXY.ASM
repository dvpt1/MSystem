; GMOUSEXY.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mouse.mac
include	conio.mac

.CODE

;------ Устанавливает позицию курсора "мыши"
func	gmousexy,<byte X,byte Y>,,,public
	if$	<cs:IsMouse e TRUE>
	 mov	CL, 3
	 xor	DX, DX
	 mov	DL , X
	 add	DL, cs:ScrnMinX
	 shl	DX, CL
	 xor	BX, BX
	 mov	BL , Y
	 add	BL, cs:ScrnMinY
	 shl	BX, CL
	 mov	CX, BX
	 mov	AX, 0004h
	 int	33h
	endif$
endf

END
