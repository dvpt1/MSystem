; ARGN.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	sys.mac

.CODE

;------ Количество параметров
func	argn,,<DI>,,public
	mov	AX, cs:PSPSeg
	mov	ES, AX
	xor	AX, AX
	mov	DI, 81h
	mov	DH, FALSE
	while	<<<DL ES:[DI]> ne NULL and>,DL ne 0Dh>
		if$	<DL e ' '>
			if$	<DH e TRUE>
				mov	DH, FALSE
			endif$
		else$
			if$	<DH e FALSE>
				mov	DH, TRUE
				inc	AX
			endif$
		endif$
		inc	DI
	endwh
endf	<word>

END
