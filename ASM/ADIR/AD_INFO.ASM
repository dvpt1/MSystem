; AD_INFO.ASM
; 15.05.92
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include string.mac
include mmacros.mac
include math.mac

include adir.mac
include adir.equ

.CODE

func	info,,,,public
	xor	AX, AX
	mov	word ptr total, AX
	mov	word ptr total+2, AX
	if$	<count ne 0>
	 for	SI,1,count
	  mov	AX, SI
	  dec	AX
	  mindex DI, AX, lendta
	  add	DI, p_dir
	  add	DI, 05h
	  add32	<word ptr total+2> <word ptr total>,<word ptr [DI]+2> <word ptr [DI]>,<word ptr total> <word ptr total+2>
	 endfor
	endif$
endf

END
