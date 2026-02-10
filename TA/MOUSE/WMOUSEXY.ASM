; WMOUSEXY.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mouse.mac
include	conio.mac

.CODE

;------ Возвращает позицию курсора "мыши"
func	wmousexy,,,,public
	if$	<cs:IsMouse e TRUE>
	 mov	AX, 0003h
	 int	33h
	 mov	BX, CX
	 mov	CL, 3
	 shr	DX, CL
	 sub	DL, cs:ScrnMinX
	 shr	BX, CL
	 sub	BL, cs:ScrnMinY
	 mov	DH, BL
	endif$
endf	<DL DL x,DH DH y>

END
