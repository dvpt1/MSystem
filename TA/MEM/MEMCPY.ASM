; MEMCPY.ASM
; 21.02.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Копировать память count byte (cld)
func	memcpy,<near dest,near src,CX count>,<SI,DI>,,public
	jcxz	refusal
	mov	SI, src
	mov	DI, dest
	push	DS
	pop	ES
	cld
	rep	movsb
refusal:
endf

END
