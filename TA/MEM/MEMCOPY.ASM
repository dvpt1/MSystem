; MEMCOPY.ASM
; 21.02.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Копировать память count byte (std)
func	memcopy,<near dest,near src,CX count>,<SI,DI>,,public
	jcxz	refusal
	mov	SI, src
	mov	DI, dest
	push	DS
	pop	ES
	std
	rep	movsb
refusal:
endf

END
