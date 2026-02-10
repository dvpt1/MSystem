; AD_FIND.ASM
; 15.05.92
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include mem.mac
include string.mac
include mmacros.mac
include dir.mac

include adir.mac
include adir.equ

.CODE

func	_fmem,<word InxCur>
	test	sdta+15h, DIRECTORY
	if$	<e>
	 strlow	<@ sdta+1Eh>
	endif$
	strfill	<' ',@ sdta+1Eh,lenfile>
	mov	AX, InxCur
	dec	AX
	mindex	BX, AX, lendta
	add	BX, p_dir
	memcpy	<* BX,@ sdta+15h,lendta>
endf

func	ffind,,,,public
	files	<0,ANYFILE,* p_path,@ cs:__fmem>,<count>
endf

END
