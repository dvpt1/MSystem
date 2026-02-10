; MKEYS_ON.ASM
; Конюхов Д.Л.
.MODEL SMALL
include	msystem.mac
include	sys.mac
include	mkeys.m
include	mkeys.e
.CODE
;------ Откpывает стpоку меню
func	mkeys_on,<AL is_on>,,,public
	if$	<is_on e TRUE>
	 getmem <LENKEYP>,<BX>
	 mov	DX, cs:CurrentKeys
	 mov	cs:CurrentKeys, BX
	 mov	[BX]+4, DX
	 mov	DX, cs:CountKeys
	 mov	[BX]+2, DX
	 mov	DX, cs:PointerKeys
	 mov	[BX], DX
	 mov	cs:CountKeys, NULL
	 getmem <MAXKEYS*SIZEKEYS>,<cs:PointerKeys>
	else$
	 mov	CX, cs:CountKeys
	 mov	AX, SIZEKEYS
	 mul	CX
	 release	<* cs:PointerKeys,AX>
	endif$
endf
END
