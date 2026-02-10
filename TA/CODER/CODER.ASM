; CODER.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Шифровать/Дешифровать
func	coder,<byte cip,near ciphing,word count,near keyword,word kount>,<SI,DI>,,public
	mov	DX, count
	dec	DX
	mov	CX, kount
	dec	CX
	mov	BX, ciphing
	if$	<DX e CX>
		if$	<<<AL cip> e TRUE>>
			for	SI,0,DX
				mov	AX, SI
				shl	AX, 1
				mov	DI, keyword
				add	DI, AX
				mov	DI, [DI]
				mov	AL, [SI+BX]
				mov	AH, [DI+BX]
				mov	[SI+BX], AH
				mov	[DI+BX], AL
			endfor
		else$
			for	SI,DX,0,,,revers
				mov	AX, SI
				shl	AX, 1
				mov	DI, keyword
				add	DI, AX
				mov	DI, [DI]
				mov	AL, [SI+BX]
				mov	AH, [DI+BX]
				mov	[SI+BX], AH
				mov	[DI+BX], AL
			endfor
		endif$
	else$
		if$	<<<AL cip> e TRUE>>
			for	SI,0,DX
				mov	AX, SI
				shl	AX, 1
				mov	DI, keyword
				add	DI, AX
				mov	DI, [DI]
				if$	<DI be DX>
					mov	AL, [SI+BX]
					mov	AH, [DI+BX]
					mov	[SI+BX], AH
					mov	[DI+BX], AL
				endif$
			endfor
		else$
			for	SI,DX,0,,,revers
				mov	AX, SI
				shl	AX, 1
				mov	DI, keyword
				add	DI, AX
				mov	DI, [DI]
				if$	<DI be DX>
					mov	AL, [SI+BX]
					mov	AH, [DI+BX]
					mov	[SI+BX], AH
					mov	[DI+BX], AL
				endif$
			endfor
		endif$
	endif$
endf

END
