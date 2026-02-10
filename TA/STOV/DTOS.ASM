; DTOS.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include math.mac

.CODE

;------	Преобразует dword в string
func	dtos,<dword val,near string,word radx>,<SI,DI>,4,public
	radixs	EQU	[BP]-4
	mov	AX, 1		; вычисл. radixs
	xor	DX, DX
	if$	<<<DI radx> e 0>>
		mov	CX, 10
	else$
		mov	CX, DI
	endif$
	dec	CX
	if$	<CX ne 0>
		do	CX
			push	CX
			mov	BX, AX
			mul32	<DX BX,0 10>
			pop	CX
		enddo
	endif$
	mov	radixs, AX
	mov	radixs+2, DX
	mov	SI, string
	mov	BL, FALSE	; для ' '
	repeat
		push	BX
		div32	<val,radixs>
		pop	BX
		mov	DL, AL
		add	AL, '0'
		if$	<BL e TRUE>
			mov	[SI], AL
		else$
			if$	<AL e '0'>
				if$	<<<CX radixs> e 1>>
					mov	[SI], AL
				else$
					if$	<DI e 0>
						dec	SI
					else$
						mov	byte ptr [SI], ' '
					endif$
				endif$
			else$
				mov	[SI], AL
				mov	BL, TRUE
			endif$
		endif$
		inc	SI
		push	BX
		xor	DH, DH
		mul32	<radixs,0 DX>,<BX CX>	; вычисл. остаток от деления
		sub32	<word ptr val+2> <word ptr val>,CX BX,<word ptr val> <word ptr val+2>
		div32	<radixs,0 10>,<radixs>	; вычисл. след. radixs
		pop	BX
	until	<<<CX radixs> e 0>> }
	mov	byte ptr [SI], NULL
endf

END
