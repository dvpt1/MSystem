; WTOSH.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	stov.mac

.CODE

;------	Преобразует word в string hex
func	wtosh,<word val,near string>,<SI>,,public
	mov	SI, string
	mov	AL, val+1
	mov	CL, 4
	shr	AL, CL
	btoh	<AL>,<[SI]>
	mov	AL, val+1
	and	AL, 00001111b
	btoh	<AL>,<[SI]+1>
	mov	SI, string
	mov	AL, val
	mov	CL, 4
	shr	AL, CL
	btoh	<AL>,<[SI]+2>
	mov	AL, val
	and	AL, 00001111b
	btoh	<AL>,<[SI]+3>
	mov	byte ptr [SI]+4, 0
endf

END
