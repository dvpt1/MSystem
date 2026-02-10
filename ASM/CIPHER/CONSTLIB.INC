;───21.09.90──────────────────────────── Автор: Конюхов Д.Л.─────────;
;	;
;	Библиотека глобальных констант	MASM	;
;	;
;────────────────────────────────────────────────────────────────────;
;───────────── Microsoft (R) Macro Assembler	Version 4.0 ───────────;
;────────────────────────────────────────────────────────────────────;
;
;title CONSTLIB.INC
;
;────────────────────────────────────────────────────────────────────;
;	Блок глобальных констант
;────────────────────────────────────────────────────────────────────;
CODE SEGMENT PUBLIC
; Булевые константы
	TRUE	equ	1	; Правда
	FALSE	equ	0	; Ложь
; Коды управляющих клавиш
	NULLKEY	equ	0
	LEFTKEY	equ	75
	UPKEY	equ	72
	RIGHTKEY	equ	77
	DOWNKEY	equ	80
	HOMEKEY	equ	71
	ENDKEY	equ	79
	PGUPKEY	equ	73
	PGDNKEY	equ	81
	INSKEY	equ	82
	F1KEY	equ	59
	F2KEY	equ	60
	F3KEY	equ	61
	F4KEY	equ	62
	F5KEY	equ	63
	F6KEY	equ	64
	F7KEY	equ	65
	F8KEY	equ	66
	F9KEY	equ	67
	F10KEY	equ	68
	CRKEY	equ	13
	ESCKEY	equ	27
	DELRKEY	equ	83
	DELLKEY	equ	8
CODE ENDS
