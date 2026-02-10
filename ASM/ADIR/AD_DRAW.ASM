; AD_DRAW.ASM
; 15.05.92
; äÆ≠ÓÂÆ¢ Ñ.ã.

.MODEL SMALL

include msystem.mac
include conio.mac

.CODE

box1	db '€ﬂ€€€‹€€ ',0

func	draw,,,,public
	drawbox <cs:ScrnMinX,cs:ScrnMinY,cs:ScrnMaxX,cs:ScrnMaxY,@ box1>
	mov	CL, cs:ScrnMinY
	add	CL, 2
	drawbox <cs:ScrnMinX,cs:ScrnMinY,cs:ScrnMaxX,CX,@ box1>
	mov	CL, cs:ScrnMaxY
	sub	CL, 3
	drawbox <cs:ScrnMinX,CX,cs:ScrnMaxX,cs:ScrnMaxY,@ box1>
	mov	CL, cs:ScrnMinY
	add	CL, 3
	mov	DL, cs:ScrnMaxY
	sub	DL, 4
	drawbox <51,CX,51,DX,@ box1>
endf

END
