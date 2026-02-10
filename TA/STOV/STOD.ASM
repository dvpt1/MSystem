; STOD.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	math.mac

.CODE

;------	Преобразует string в dword
func	stod,<near string>,<SI>,,public
	mov	SI, string
	xor	AX, AX
	xor	DX, DX
	xor	BX, BX
	while	<<<BL [SI]> ne NULL>>
		if$	<BL ne ' '>
			sub	BL, '0'
			mov	CX, AX
			push	SI
			push	BX
			mul32	<DX CX,0 10>
			pop	BX
			pop	SI
			xor	CX, CX
			add32	DX AX, CX BX
		endif$
		inc	SI
	endwh
endf	<dword>

END
