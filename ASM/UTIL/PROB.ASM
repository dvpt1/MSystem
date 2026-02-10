; INSTPAY.ASM
; 21.10.91
; Конюхов Д.Л.
;
include d:\tasm\lib\asmlib.mac
include d:\tasm\lib\asmlib.ext
include d:\tasm\lib\constlib.equ
include mstruc.mac
include mmacros.mac
include mbios.mac
include mdos.mac
;
CODE	SEGMENT
	org 100h
	ASSUME CS:CODE, DS:CODE
START:	jmp BEGIN
s	db 1000 dup('.')
	db 0
w	dw 12345
b	db 123
BEGIN:
	INITDISPLAY
	SETCOLOR 01101111b
	CLRSCR
	GetVideoOffset 10,10,79,w
	WRITEWXY 0,0,w
;	WRITESXY 0,0,@ s
;	clrscr
	PutStringVideo 0B800h,w,@ s,0000,4000,01101111b

	Quit
;
CODE	ENDS
	END START
