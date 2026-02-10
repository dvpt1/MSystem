; WTOS.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include mmacros.mac

.CODE

;------	Преобразует word в string
func	wtos,<word val,near string,word radx>,<SI,DI>,,public
	if$	<<<DI radx> e 0>>
		mov	CX, 10000
	else$
		power10	DI, CX
	endif$
	mov	AX, val
	mov	SI, string
	mov	BL, FALSE	; для ' '
	repeat
		xor	DX, DX
		div	CX
		add	AL, '0'
		if$	<BL e TRUE>
			mov	[SI], AL
		else$
			if$	<AL e '0'>
				if$	<CX e 1>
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
		push	DX	; сохр. остаток от деления
		mov	AX, CX
		mov	CX, 10
		xor	DX, DX
		div	CX
		mov	CX, AX
		pop	AX	; В AX ост. от деления из DX
	until	<CX e 0>
	mov	byte ptr [SI], NULL
endf

END
