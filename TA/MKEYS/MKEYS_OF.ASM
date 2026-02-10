; MKEYS_OF.ASM
; Конюхов Д.Л.
.MODEL SMALL
include	msystem.mac
include	sys.mac
include	mkeys.m
include	mkeys.e
.CODE
;------ Закpывает стpоку меню
func	mkeys_of,,,,public
	freemem	<* cs:PointerKeys>
	mov	BX, cs:CurrentKeys
	mov	DX, [BX]
	mov	cs:PointerKeys, DX
	mov	DX, [BX]+2
	mov	cs:CountKeys, DX
	mov	DX, [BX]+4
	mov	BX, cs:CurrentKeys
	mov	cs:CurrentKeys, DX
	freemem	<* BX>
endf
END
