; COLOR.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	conio.mac

.CODE

common	<label	ExtaAttr	dword>			; Цвет
common	<byte	SayAttr	CYAN*16+WHITE>			; Цвет общий GET,PROMPT,CHOISE
common	<byte	GetAttr	LIGHTGRAY*16+BLACK>		; Цвет выбраного GET,PROMPT,CHOISE
common	<byte	NotAttr	CYAN*16+LIGHTGRAY>		; Цвет невыбpаного GET,PROMPT,CHOISE
common	<byte	HotAttr	CYAN*16+YELLOW>			; Цвет горячей клавиши PROMPT

;------ Устанавить/Возвpатить палитpу цветов
func	color,<dword attrs>,,,public
	mov	BX, attrs
	mov	CX, attrs+2
	mov	cs:ScrnAttr, BL
	mov	AX, word ptr cs:ExtaAttr
	mov	DX, word ptr cs:ExtaAttr+2
	mov	word ptr cs:ExtaAttr, BX
	mov	word ptr cs:ExtaAttr+2, CX
endf	<dword>

END
