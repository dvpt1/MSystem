; BTOS.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include mmacros.mac

.CODE

;------	Преобразует byte в string
func	btos,<byte val,near string,word radx>,<SI,DI>,,public
	if$	<<<DI radx> e 0>>
		mov	CX, 100
	else$
		power10	DI, CX
	endif$
	mov	AL, val
	mov	SI, string
	mov	BL, FALSE	; для ' '
	repeat
		xor	AH, AH
		div	CL
		add	AL, '0'
		if$	<BL e TRUE>
			mov	[SI], AL
		else$
			if$	<AL e '0'>
				if$	<CL e 1>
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
		mov	BH, AH	; сохр. остаток от деления
		mov	AL, CL
		mov	CL, 10
		xor	AH, AH
		div	CL
		mov	CL, AL
		mov	AL, BH	; В AL ост. от деления из AH
	until	<CL e 0>
	mov	byte ptr [SI], NULL
endf

END
