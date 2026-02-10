; CGETS.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mmacros.mac
include mbios.mac
include	conio.mac
include kbd.mac

.CODE
private	<byte	insr	FALSE>
;------ Редактирует на экране строку символов ASCIIZ
func	cgets,<near String>,<SI,DI>,4,public
	len	equ	[BP]-2
	pos	equ	[BP]-4
	LenString	* String, len
	mov	word ptr pos, 1
	GetCursorXY	<cs:ScrnPage>,<>
	xor	AX, AX
	repeat
	push	DX
	switch	AL,<DELLKEY,NULLKEY>,L
	LoadAddress DS,DS,SI,String
	LoadAddress ES,DS,DI,String
	if$	<cs:insr e TRUE>
	add	DI, pos		; s[pos-1] = AL
	dec	DI
	mov	ES:[DI], AL
	else$
	add	DI, len		; s[len-1]] --> s[len-2]
	dec	DI
	add	SI, len
	sub	SI, 2
	mov	CX, len
	sub	CX, pos
	InsChar	AL, std
	endif$
	if$	<<<AX pos> b len>>	; pos < len
	inc	word ptr pos
	endif$
	case	1 {
	if$	<<<CX pos> a 1>>
	LoadAddress DS,DS,SI,String
	LoadAddress ES,DS,DI,String
	if$	<cs:insr e TRUE>
	add	DI, pos
	sub	DI, 2
	mov	byte ptr ES:[DI], ' '	; s[pos-2] = ' '
	else$
	add	SI, pos		; s[pos-1] --> s[pos-2]
	dec	SI
	add	DI, pos
	sub	DI, 2
	mov	CX, len
	sub	CX, pos
	inc	CX
	InsChar	' ',cld
	endif$
	dec	word ptr pos
	endif$
	case	2 {
	switch	AH,<<UPKEY,LEFTKEY>,<DOWNKEY,RIGHTKEY>,HOMEKEY,ENDKEY,INSKEY,DELRKEY>
	case	1
	if$	<<<CX pos> a 1>>
	dec	word ptr pos
	endif$
	case	2
	if$	<<<AX pos> b len>>
	inc	word ptr pos
	endif$
	case	3
	mov	word ptr pos, 1
	case	4
	mov	AX, len
	mov	pos, AX
	case	5
	not	cs:insr
	and	cs:insr, 00000001b
	case	6
	LoadAddress DS,DS,SI,String
	LoadAddress ES,DS,DI,String
	if$	<cs:insr e TRUE>
	add	DI, pos
	dec	DI
	mov	byte ptr ES:[DI], ' '	; s[pos-1] = ' '
	else$
	add	SI, pos		; s[pos] --> s[pos-1]
	add	DI, pos
	dec	DI
	mov	CX, len
	sub	CX, pos
	InsChar	' ',cld
	endif$
	endcase
	endcase
	pop	CX
	push	CX
	LoadAddress DS,DS,SI,String
	LoadAddress	ES,cs:ScrnSegm
	GetVideoOff	CL,CH,cs:ScrnCurX,DI
	mov	AH, cs:ScrnAttr
	mov	BX, 1
	cld
	while	<<<AL [SI]> ne 0>>
		stosw
		if$	<BX e pos>
			mov	DX, CX
			PutCursorXY	<,,cs:ScrnPage>
			mov	AH, cs:ScrnAttr
		endif$
		if$	<CL b cs:ScrnMaxX>
			inc	CL
		else$
			if$	<CH b cs:ScrnMaxY>
				inc	CH
			else$
				mov	CH, cs:ScrnMinY
			endif$
			mov	CL, cs:ScrnMinX
			GetVideoOff	CL,CH,cs:ScrnCurX,DI
			mov	AH, cs:ScrnAttr
		endif$
		inc	BX
		inc	SI
	endwh
	KBDRead	,<AL,AH>
	pop	DX
	until	<AL e CRKEY or,AL e ESCKEY>,L
endf

END
