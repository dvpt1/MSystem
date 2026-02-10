; RECDEL.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	io.mac
include	math.mac
include	rec.e

.CODE

;------	Удалить текущую запись в файле
func	recdelete,<near rec>,<SI>,4,public
	Nz	EQU	[BP]-4
	mov	SI, rec
	frecno	<RCHANDLE>,<Nz>
	fread	<BX,* RCBUFFER,RCSIZE>,<AX>
	push	word ptr Nz+2
	push	word ptr Nz
	cycle
	 fread	<BX,* RCBUFFER,RCSIZE>,<AX>
	 if$	<AX ne RCSIZE>
	  break
	 endif$
	 fseek  <BX,Nz>
	 fwrite <BX,* RCBUFFER,RCSIZE>
	 frecno <BX>,<Nz>
	 fread  <BX,* RCBUFFER,RCSIZE>
	continue
	endcyc
	fseek	<BX,Nz>
	ftrunc	<BX>
	pop	word ptr Nz
	pop	word ptr Nz+2
	fsize	<BX>,<AX DX>
	push	AX
	push	DX
	if$	<DX e Nz+2 and,AX e Nz>
	 sub32	<Nz+2> <Nz>,<0> <RCSIZE>,<Nz> <Nz+2>
	endif$
	pop	DX
	pop	AX
	if$	<DX ne 0 or,AX ne 0>
	 fseek	<BX,Nz>
	endif$
endf

END
