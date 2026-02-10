; BTOSH.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include stov.mac

.CODE

;------	Преобразует byte в string hex
func	btosh,<byte val,near string>,<SI>,,public
	mov	SI, string
	mov	AL, val
	mov	CL, 4
	shr	AL, CL
	btoh	<AL>,<[SI]>
	mov	AL, val
	and	AL, 00001111b
	btoh	<AL>,<[SI]+1>
	mov	byte ptr [SI]+2, 0
endf

END
