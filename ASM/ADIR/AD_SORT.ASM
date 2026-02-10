; AD_SORT.ASM
; 15.05.92
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include conio.mac
include string.mac
include mem.mac
include sort.m

include adir.mac
include adir.equ

.CODE

func	_fcmp,<near i1,near i2>
	add	DX, i1
	add	DX, 08h
	mov	BX, i2
	add	BX, 08h
	memcmp	<* DX,* BX,lenfile>
	if$	<b>
	 CLC_TRUE
	else$
	 STC_FALSE
	endif$
endf

func	fsort,,,,public
	if$	<count ne 0>
	 mov	CX, count
	 dec	CX
	 asort	<0,CX,* p_dir,lendta,@ cs:__fcmp>
	endif$
endf

END
