; SAY.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	conio.mac
include	mouse.mac
include stov.mac
include	string.mac

.CODE

;------ Выводит на экран переменную по формату
func	say,<near value,near format>,<DS,SI,DI>,16,public
	buffer	EQU	[BP]-16
	mouse_off
	mov	DI, format
	add	DI, 2
	stow	<* DI>,<CX>
	mov	DX, SS
	mov	SI, value
	mov	DI, format
	mov	AX, [DI]
	switch	AX,<'S%','C%','B%','W%','D%','F%','B$','W$','D#','T#','B@','W@'> {
	case	1 }
		cputs	<* SI>
	case	2 }
		cputc	<* SI,CX>
	case	3 }
		mov	DS, DX
		btos	<[SI],@ buffer,CX>
		cputs	<@ buffer>
	case	4 }
		mov	DS, DX
		wtos	<[SI],@ buffer,CX>
		cputs	<@ buffer>
	case	5 }
		mov	DS, DX
		dtos	<[SI],@ buffer,CX>
		cputs	<@ buffer>
	case	6 }
		mov	DS, DX
		ftos	<[SI],@ buffer,CX>
		cputs	<@ buffer>
	case	7
		mov	DS, DX
		btosh	<[SI],@ buffer>
		cputs	<@ buffer>
	case	8
		mov	DS, DX
		wtosh	<[SI],@ buffer>
		cputs	<@ buffer>
	case	9
		mov	DS, DX
		dttos	<[SI],@ buffer>
		cputs	<@ buffer>
	case	10
		mov	DS, DX
		tmtos	<[SI],@ buffer>
		cputs	<@ buffer>
	case	11
		mov	DS, DX
		btosb	<[SI],@ buffer>
		cputs	<@ buffer>
	case	12
		mov	DS, DX
		wtosb	<[SI],@ buffer>
		cputs	<@ buffer>
	endcase
	mouse_on
endf

END
