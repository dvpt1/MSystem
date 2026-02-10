; MOUSEWIN.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mouse.mac

.CODE

;------ Установка окна отобpажения "мыши"
func	mousewin,<byte left,byte top,byte right,byte bottom>,,,public
	if$	<cs:IsMouse e TRUE>
	 mov	CL, 3
	 xor	BX, BX
	 mov	BL, left
	 shl	BX, CL
	 xor	DX, DX
	 mov	DL, right
	 shl	DX, CL
	 mov	CX, BX
	 mov	AX, 0007h
	 int	33h
	 mov	CL, 3
	 xor	BX, BX
	 mov	BL, top
	 shl	BX, CL
	 xor	DX, DX
	 mov	DL, bottom
	 shl	DX, CL
	 mov	CX, BX
	 mov	AX, 0008h
	 int	33h
	 mov	CL, 3
	 xor	BX, BX
	 mov	BL, left
	 add	BL, right
	 shr	BL, 1
	 shl	BX, CL
	 xor	DX, DX
	 mov	DL, top
	 shl	DX, CL
	 mov	CX, BX
	 mov	AX, 0004h
	 int	33h
	endif$
endf

END
