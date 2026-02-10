; COMMAND.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include sys.mac
include	mmacros.mac
include mdos.mac

.CODE

private	<word old_ss 0,word old_sp 0>
EPB	struc
env	dw	0
prm	dd	0
fcb1	dd	0
fcb2	dd	0
EPB	ends
private	<word dta_seg 0,word dta_off 0>

;------ 
func	command,<near scmd,near sprm>,<DS,SI,DI>,,public
	getdta	,<cs:dta_off cs:dta_seg>
	push	DS
	NewStack cs:old_ss,cs:old_sp
	mov	AX, cs:EnvSeg
	mov	cs:EPB.env, AX
	mov	AX, DS
	mov	DX, sprm
	mov	word ptr cs:EPB.prm, DX
	mov	word ptr cs:EPB.prm+2, AX
	mov	DX, scmd
	push	CS
	pop	ES
	mov	BX, offset cs:EPB
	mov	AX, 4B00h	; загр. и выпол.
	int	21h
	OldStack cs:old_ss,cs:old_sp
	pop	DS
	pushf
	push	AX	; сохр. результ.
	setdta	<cs:dta_seg cs:dta_off>
	pop	AX
	popf
endf	<word>

END
