; MEMXCHG.ASM
; 21.02.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Поменять области памяти
func	memxchg,<near dest,near src,CX count>,<SI,DI>,,public
	jcxz	refusal
	mov	SI, dest
	mov	DI, src
	for	DX, 1, CX
	 mov	AL, [SI]
	 xchg	AL, [DI]
	 xchg	AL, [SI]
	 inc	SI
	 inc	DI
	endfor
refusal:
endf

END
