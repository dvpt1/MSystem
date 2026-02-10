; GETENV.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	sys.mac
include mmacros.mac

.CODE

;------	Параметр из окружения
func	getenv,<near ENV,near prmenv>,<SI,DI>,,public
	mov	SI, prmenv
	mov	byte ptr [SI], 0
	mov	AX, cs:EnvSeg
	mov	ES, AX
	LenString * ENV, BX
	mov	DX, ENV
	xor	DI, DI
	while	<<<AX ES:[DI]> ne 0>>
		mov	AX, DI	; push DI
		mov	SI, DX
		mov	CX, BX
		repe	cmpsb
		if$	<e and,<<CL ES:[DI]> e '='>>
			inc	DI	; игнор. знак =
			mov	SI, prmenv
			repeat
				mov	AL, ES:[DI]
				mov	[SI], AL
				inc	DI
				inc	SI
			until	<AL e 0>
			break
		endif$
		mov	DI, AX
		inc	DI
	endwh
endf

END
