; RANDOM.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Переменные RANDOM
private	<word	Multiplier	25173>	; Множитель (25173)
private	<word	Addition	13849>	; Добавка   (13849)
private	<word	Module		65535>	; Модуль    (65536)
private	<word	Storage		0>	; Заготовка

;------ Инициализирует псевдо-генератор случайных чисел
func	randomize,,,,public
	mov	AH, 2Ch		; Получить время
	int	21h
	add	DX, CX		; Сек./Сотые доли сек. + Часы/Мин.
	mov	AX, 3		; * 3
	mul	DX		; (Max=21150 * 3)
	mov	cs:Storage, AX	; Заготовка
endf

;------ Собственно псевдо-генератор случайных чисел
func	random,<AX MaxRandom>,,,public
	xor	DX, DX
	mul	cs:Storage
	div	cs:Module
	push	AX
	mov	AX, cs:Multiplier
	mul	cs:Storage
	add	AX, cs:Addition
	xor	DX, DX
	div	cs:Module
	mov	cs:Storage, DX
	pop	AX
endf	<word>

END
