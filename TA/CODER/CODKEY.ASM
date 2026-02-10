; CODKEY.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mmacros.mac
include	mbios.mac
include	coder.m

.CODE

;------ Тусовать ключи Шифровки/Дешифровки
func	codkey,<near keyword,word kount>,<SI,DI>,,public
	dec	word ptr kount
	xor	CX, CX
	mov	BX, keyword
	mov	AX, kount
	shl	AX, 1
	for	SI,0,AX,2
		mov	[SI+BX], CX
		inc	CX
	endfor
	inc	word ptr kount
	randomize
	repeat
		random	<kount>,<SI>
		shl	SI, 1
		random	<kount>,<DI>
		shl	DI, 1
		mov	AX, [SI+BX]
		mov	DX, [DI+BX]
		mov	[SI+BX], DX
		mov	[DI+BX], AX
		KBDStatus
	until	<ne>
	KBDRead
endf	<word>

END
