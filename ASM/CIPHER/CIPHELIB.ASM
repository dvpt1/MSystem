;───21.09.90──────────────────────────── Автор: Конюхов Д.Л.─────────;
;	;
;	Библиотека процедур MASM и макрокоманд	;
;	;
;────────────────────────────────────────────────────────────────────;
;─────────── Microsoft (R) Macro Assembler	Version 4.0 ─────────────;
;────────────────────────────────────────────────────────────────────;
;
title MASMLIB.ASM
;
INCLUDE CIPHEMAC.INC    ; Макрокоманды
INCLUDE CONSTLIB.INC	; Глобальные константы
;
CODE SEGMENT PUBLIC
	ASSUME CS:CODE, DS:CODE	; Установка сегментных регистров
;────────────────────────────────────────────────────────────────────;
;	Блок объявлений глобальных процедур и функций
;────────────────────────────────────────────────────────────────────;
; для работы с экраном
	PUBLIC	_INITDISPLAY
	PUBLIC	_GOTOXY
	PUBLIC	_WHEREXY
; для ввода/вывода на экран
	PUBLIC	_WRITEC
	PUBLIC	_WRITES
	PUBLIC	_READS
; для работы с каталогом
	PUBLIC	_GETDIR
	PUBLIC	_SETDTA
	PUBLIC	_FINDFIRST
	PUBLIC	_FINDNEXT
; для работы с клавиатурой
	PUBLIC	_READKEY
	PUBLIC	_PRESKEY
; для работы с переменными типа char
	PUBLIC	_FILLCHAR
; для работы с переменными типа string
	PUBLIC	_LEN
	PUBLIC	_LTRIM
	PUBLIC	_RTRIM
	PUBLIC	_CONCAT
	PUBLIC	_DELETE
	PUBLIC	_INSERT
	PUBLIC	_GIVES
; для работы с файлами
	PUBLIC	_OPENF
	PUBLIC	_READF
	PUBLIC	_WRITEF
	PUBLIC	_CLOSEF
	PUBLIC	_SEEKF
	PUBLIC	_RECNOF
; утилитные процедуры
	PUBLIC	_BOXDRAW
	PUBLIC	_SAVESCREEN
	PUBLIC	_RESTSCREEN
; псевдо-генератор случайных чисел
	PUBLIC	_RANDOMIZE
	PUBLIC	_RANDOM
; для работы с "окружением"
	PUBLIC	_PATHEXEC
;────────────────────────────────────────────────────────────────────;
;	Блок объявлений глобальных переменных
;────────────────────────────────────────────────────────────────────;
	PUBLIC	MASMLIB_END
	PUBLIC	ERROR
	PUBLIC	TextAttr
	PUBLIC	NumbScrn
	PUBLIC	RegmScrn
	PUBLIC	SegmScrn
	PUBLIC	MaxTextX
	PUBLIC	MaxTextY
; Переменные READ
	PUBLIC	EditKey1
	PUBLIC	EditKey2
;────────────────────────────────────────────────────────────────────;
;	Блок глобальных переменных
;────────────────────────────────────────────────────────────────────;
	ERROR	dw	?	; Ошибка
	TextAttr	db	?	; Выдаваемый аттрибут
	NumbScrn	db	?	; Страница
	RegmScrn	db	?	; Текущий режим экрана
	SegmScrn	dw	?	; Адрес дисплея
	MaxTextX	db	?	; Максимальная колонка дисплея
	MaxTextY	db	?	; Максимальная строка дисплея
; Переменные READ
	EditKey1	db	?
	EditKey2	db	?
;════════════════════════════════════════════════════════════════════;
;	Процедуры и функции для работы с экраном
;════════════════════════════════════════════════════════════════════;
;────────────────────────────────────────────────────────────────────;
;	Эта подпрограмма инициализирует дисплей	;
;────────────────────────────────────────────────────────────────────;
_INITDISPLAY	PROC	NEAR
	mov	AH, 0Fh	; Характеристики экрана
	int	10h
	dec	AH	; MaxTextX - 1
	mov	MaxTextX, AH	; Максимальная колонка дисплея
	mov	RegmScrn, AL	; Текущий режим экрана
	mov	NumbScrn, BH	; Страница
	cmp	RegmScrn, 0FFh	; Проверка на режим 80 * 43
	je	M1_INITDISPLAY
	mov	MaxTextY, 24	; Максимальная строка дисплея для CGA
	jmp	M2_INITDISPLAY
M1_INITDISPLAY:
	mov	MaxTextY, 42	; Максимальная строка дисплея для EGA
M2_INITDISPLAY:
	cmp	RegmScrn, 7	; Проверка на MonoDisplay
	je	M3_INITDISPLAY
	mov	AX, 0B900h	; Длина смещения
	sub	AX, 0B800h	; с учетом
	mul	word ptr NumbScrn	; номера страницы
	mov	SegmScrn, 0B800h	; Адрес дисплея
	add	SegmScrn, AX	; с учетом номера страницы
	jmp	M4_INITDISPLAY
M3_INITDISPLAY:
	mov	SegmScrn, 0B000h	; Адрес дисплея
M4_INITDISPLAY:
	ret
_INITDISPLAY	ENDP
;────────────────────────────────────────────────────────────────────;
;	Эта подпрограмма устанавливает позицию курсора	;
;────────────────────────────────────────────────────────────────────;
_GOTOXY	PROC	NEAR
	mov	AH, 02h
	mov	BH, NumbScrn
	int	10h
	ret
_GOTOXY	ENDP
;────────────────────────────────────────────────────────────────────;
; Эта подпрограмма читает позицию (X-DL,Y-DH) и тип (CX) курсора	;
;────────────────────────────────────────────────────────────────────;
_WHEREXY	PROC	NEAR
	mov	AH, 03h
	mov	BH, NumbScrn
	int	10h
	ret
_WHEREXY	ENDP
;════════════════════════════════════════════════════════════════════;
;	Процедуры и функции для ввода/вывода на экран
;════════════════════════════════════════════════════════════════════;
;────────────────────────────────────────────────────────────────────;
;	Эта подпрограмма выводит на экран символ в AL (CX - коэф. повт.) ;
;────────────────────────────────────────────────────────────────────;
_WRITEC	PROC	NEAR
	mov	AH, 09h
	mov	BH, NumbScrn
	mov	BL, TextAttr
	int	10h
	ret
_WRITEC	ENDP
;────────────────────────────────────────────────────────────────────;
;	Эта подпрограмма выводит на экран строку символов	;
;────────────────────────────────────────────────────────────────────;
_WRITES	PROC	NEAR
	push BP
	mov	BP, SP
	push ES
	les	SI, [BP+4]	; Загрузка адреса строки ES:SI
	mov	AH, 03h	; Где курсор
	mov	BH, NumbScrn	; Страница
	int	10h
M1_WRITES:
	mov	AL, ES:[SI]	; Выборка вывод. символа
	cmp	AL, 00h	; Пров. на символ конца стр.
	je	M2_WRITES	; если 00h, завершить
	mov	AH, 09h	; Вывод символа и атрибута на экран
	mov	BH, NumbScrn	; Страница
	mov	BL, TextAttr	; Выдаваемый аттрибут
	mov	CX, 1	; Коэф. повторения
	int	10h
	cmp	DL, MaxTextX
	je	M3_WRITES	; Если не максимальная колонка
	inc	DL	; перейти на след. колонку
	jmp	M5_WRITES
M3_WRITES:	; Если максимальная колонка
	mov	DL, 00h	; присвоить 00 номер колонки
	cmp	DH, MaxTextY
	je	M4_WRITES	; Если не максимальная строка
	inc	DH	; перейти на след. строку
	jmp	M5_WRITES
M4_WRITES:	; Если максимальная строка
	mov	DH, 00h	; присвоить 00 номер строки
M5_WRITES:
	mov	AH, 02h	; Установить поз. курсора
	mov	BH, NumbScrn	; Страница
	int	10h
	inc	SI	; След. символ
	jmp	M1_WRITES
M2_WRITES:
	pop	ES
	pop	BP
	ret	4
_WRITES	ENDP
;────────────────────────────────────────────────────────────────────;
;	Ввести строку символов	;
;────────────────────────────────────────────────────────────────────;
_READS	PROC	NEAR
	push BP
	mov	BP, SP
	push ES
	les	SI, [BP+4]	; Загрузка адреса строки ES:SI
	push ES	; OldStr:=EditStr
	push SI
	push DS
	lea	DI, OldStr
	push DI
	call _GIVES
	LEN	OldStr
	mov	Current, AL	; Текущая длина строки
	dec	Current
	WHEREXY	XEdit, YEdit	; Где курсор
	mov	Position, DL
	mov	KeyIns, TRUE
	mov	DoneEdit, TRUE
DO_WHILE_READS:
	cmp	DoneEdit, TRUE
	je	BEGIN_WHILE_READS
	jmp	END_WHILE_READS
BEGIN_WHILE_READS:
	GOTOXY	XEdit, YEdit
	les	SI, [BP+4]
	push ES
	push SI
	call _WRITES	; Вывести строку символов
	GOTOXY	Position, YEdit
	READKEY
	mov	EditKey1, AL
	mov	EditKey2, AH
	cmp	EditKey1, NULLKEY	; do case1
	je	BEGIN1_CASE1_READS
	jmp	M1_CASE1_READS
BEGIN1_CASE1_READS:
	cmp	EditKey2, LEFTKEY	; do case2
	jne	M1_CASE2_READS
	mov	AL, XEdit	; if Position <> XEdit
	cmp	AL, Position
	je	END_IF1_READS
	dec	Position
END_IF1_READS:
	jmp	END_CASE2_READS
M1_CASE2_READS:
	cmp	EditKey2, RIGHTKEY
	jne	M2_CASE2_READS
	mov	AL, XEdit	; if Position <> XEdit+Current
	add	AL, Current
	cmp	AL, Position
	je	END_IF2_READS
	inc	Position
END_IF2_READS:
	jmp	END_CASE2_READS
M2_CASE2_READS:
	cmp	EditKey2, HOMEKEY
	jne	M3_CASE2_READS
	mov	AL, XEdit	; if Position <> XEdit
	cmp	AL, Position
	je	END_IF3_READS
	mov	Position, AL
END_IF3_READS:
	jmp	END_CASE2_READS
M3_CASE2_READS:
	cmp	EditKey2, ENDKEY
	jne	M4_CASE2_READS
	mov	AL, XEdit	; if Position <> XEdit+Current
	add	AL, Current
	cmp	AL, Position
	je	END_IF4_READS
	mov	Position, AL
END_IF4_READS:
	jmp	END_CASE2_READS
M4_CASE2_READS:
	cmp	EditKey2, INSKEY
	jne	M5_CASE2_READS
	cmp	KeyIns, TRUE
	jne	ELSE_IF5_READS
	mov	KeyIns, FALSE
	jmp	short END_IF5_READS
ELSE_IF5_READS:
	mov	KeyIns, TRUE
END_IF5_READS:
	jmp	END_CASE2_READS
M5_CASE2_READS:
	cmp	EditKey2, DELRKEY
	jne	END_CASE2_READS
	mov	DL, Position	; Delete(StrVar,Position-XEdit+1,1);
	sub	DL, XEdit
	inc	DL
	sub	DH, DH
	mov	CX, 1
	les	SI, [BP+4]
	push ES
	push SI
	call _DELETE
	mov	DL, ' '	; Insert(' ',StrVar,Current+1)
	les	SI, [BP+4]
	push ES
	push SI
	mov	CL, Current
	inc	CL
	sub	CH, CH
	call _INSERT
END_CASE2_READS:	; endcase2
	jmp	END_CASE1_READS
M1_CASE1_READS:
	cmp	EditKey1, DELLKEY
	jne	M2_CASE1_READS
	mov	AL, XEdit	; if Position <> XEdit
	cmp	AL, Position
	je	END_IF6_READS
	dec	Position
	mov	DL, Position	; Delete(StrVar,Position-XEdit+1,1);
	sub	DL, XEdit
	inc	DL
	sub	DH, DH
	mov	CX, 1
	les	SI, [BP+4]
	push ES
	push SI
	call _DELETE
	mov	DL, ' '	; Insert(' ',StrVar,Current+1)
	les	SI, [BP+4]
	push ES
	push SI
	mov	CL, Current
	inc	CL
	sub	CH, CH
	call _INSERT
END_IF6_READS:
	jmp	END_CASE1_READS
M2_CASE1_READS:
	cmp	EditKey1, CRKEY
	jne	M3_CASE1_READS
	mov	DoneEdit, FALSE
	jmp	END_CASE1_READS
M3_CASE1_READS:
	cmp	EditKey1, ESCKEY
	jne	M4_CASE1_READS
	mov	DoneEdit, FALSE
	push DS	; EditStr:=OldStr
	lea	DI, OldStr
	push DI
	les	SI, [BP+4]
	push ES
	push SI
	call _GIVES
	jmp	END_CASE1_READS
M4_CASE1_READS:
	cmp	KeyIns, TRUE
	jne	ELSE_IF7_READS
	mov	DL, Current	; Delete(StrVar,Current+1,1);
	inc	DL
	sub	DH, DH
	mov	CX, 1
	les	SI, [BP+4]
	push ES
	push SI
	call _DELETE
	mov	DL, EditKey1	; Insert(EditKey1,StrVar,Position-XEdit+1)
	les	SI, [BP+4]
	push ES
	push SI
	mov	CL, Position
	sub	CL, XEdit
	inc	CL
	sub	CH, CH
	call _INSERT
	jmp	short END_IF7_READS
ELSE_IF7_READS:
	mov	DL, Position	; Delete(StrVar,Position-XEdit+1,1);
	sub	DL, XEdit
	inc	DL
	sub	DH, DH
	mov	CX, 1
	les	SI, [BP+4]
	push ES
	push SI
	call _DELETE
	mov	DL, EditKey1	; Insert(EditKey1,StrVar,Position-XEdit+1)
	les	SI, [BP+4]
	push ES
	push SI
	mov	CL, Position
	sub	CL, XEdit
	inc	CL
	sub	CH, CH
	call _INSERT
END_IF7_READS:
	mov	AL, XEdit	; if Position = XEdit+Current
	add	AL, Current
	cmp	AL, Position
	je	THEN_IF8_READS
	jmp	short ELSE_IF8_READS
THEN_IF8_READS:
	mov	DoneEdit, FALSE
	jmp	short END_IF8_READS
ELSE_IF8_READS:
	inc	Position
END_IF8_READS:
END_CASE1_READS:	; endcase1
	jmp	DO_WHILE_READS
END_WHILE_READS:
	GOTOXY	XEdit, YEdit
	les	SI, [BP+4]
	push ES
	push SI
	call _WRITES	; Вывести строку символов
	pop	ES
	pop	BP
	ret	4
XEdit	db	?	; BeginX
YEdit	db	?	; BeginY
Current	db	?	; Текущая длина строки
Position	db	?	; Текущая позиция курсора по Х
DoneEdit	db	?	; Переменная цикла Edit
OldStr	db	255 dup(?)	; Старое значение строки
KeyIns	db	?	; Вставка
_READS	ENDP
;════════════════════════════════════════════════════════════════════;
;	Процедуры и функции для работы с каталогом
;════════════════════════════════════════════════════════════════════;
;────────────────────────────────────────────────────────────────────;
;	Эта подпрограмма выдает текущий каталог в DS:SI	67 байт	;
;────────────────────────────────────────────────────────────────────;
_GETDIR PROC NEAR
	push BP
	mov	BP, SP
	push DS
	lds	SI, [BP+4]	; Загрузка адреса строки DS:SI
	mov	AH, 19h	; Текущий дисковод - AL
	int	21h
	mov	AH, 'A'	; Имя
	add	AH, AL	; дисковода
	mov	[SI], AH	; '<имя>'
	mov	byte ptr [SI+1], ':'	; + ':'
	mov	byte ptr [SI+2], '\'	; + '\'
	add	SI, 3	; SI + 3
	mov	AH, 47h	; Текущий каталог
	mov	DL, 0	; Номер дисковода (0 - по умолчанию)
	int	21h
	cmp	byte ptr [SI], 0
	je	M1_GETDIR
	mov	BX, 01h
M2_GETDIR:
	cmp	byte ptr [SI+BX], 0
	je	M3_GETDIR
	inc	BX
	jmp	short M2_GETDIR
M3_GETDIR:
	mov	byte ptr [SI+BX], '\'	; + '\'
	mov	byte ptr [SI+BX+1], 0	; + 0
M1_GETDIR:
	pop	DS
	pop	BP
	ret	4
_GETDIR ENDP
;────────────────────────────────────────────────────────────────────;
;	Эта подпрограмма устанавливает DTA в DS:DX	;
;	Структура DTA	;
;	DTA	label	byte	; Метка DTA файла	;
;	db	15h dup(?)	; +00h	Резервируется	;
;	db	?	; +15h	Атрибут	;
;	dw	?	; +16h	Время создания/модификации	;
;	dw	?	; +18h	Дата создания/модификации	;
;	db	4 dup(?)	; +1Ah	Размер	;
;	db	0Dh dup(?)	; +1Eh	ASCIIZ имя	;
;────────────────────────────────────────────────────────────────────;
_SETDTA PROC NEAR
	push BP
	mov	BP, SP
	push DS
	lds	DX, [BP+4]
	mov	AH, 1Ah
	int	21h
	pop	DS
	pop	BP
	ret	4
_SETDTA ENDP
;────────────────────────────────────────────────────────────────────;
;	Найти первый элемент каталога	;
;────────────────────────────────────────────────────────────────────;
_FINDFIRST PROC NEAR
	push BP
	mov	BP, SP
	push DS
	lds	DX, [BP+4]
	mov	AH, 4Eh
	int	21h
	mov	ERROR, 00h	; Без ошибки
	jnb	ERROR_FINDFIRST	; Переход если нет ошибки
	mov	ERROR, AX	; Номер ошибки
ERROR_FINDFIRST:
	pop	DS
	pop	BP
	ret	4
_FINDFIRST ENDP
;────────────────────────────────────────────────────────────────────;
;	Найти следующий элемент каталога	;
;────────────────────────────────────────────────────────────────────;
_FINDNEXT PROC NEAR
	mov	AH, 4Fh
	int	21h
	mov	ERROR, 00h
	jnb	ERROR_FINDNEXT
	mov	ERROR, AX
ERROR_FINDNEXT:
	ret
_FINDNEXT ENDP
;════════════════════════════════════════════════════════════════════;
;	Процедуры и функции для работы с клавиатурой
;════════════════════════════════════════════════════════════════════;
;────────────────────────────────────────────────────────────────────;
; Читать знак (AL-код ASCII,AH-скан-код; если AL=0, AH сод. расш.код);
;────────────────────────────────────────────────────────────────────;
_READKEY	PROC NEAR
	mov	AH, 00h
	int	16h
	ret
_READKEY	ENDP
;────────────────────────────────────────────────────────────────────;
;	Проверка наличия знака (если есть AL=TRUE)	;
;────────────────────────────────────────────────────────────────────;
_PRESKEY	PROC NEAR
	mov	AH, 01h
	int	16h
	mov	AL, FALSE
	je	M1_PRESKEY
	mov	AL, TRUE
M1_PRESKEY:
	ret
_PRESKEY	ENDP
;════════════════════════════════════════════════════════════════════;
;	Процедуры и функции для работы с переменными типа string
;════════════════════════════════════════════════════════════════════;
;────────────────────────────────────────────────────────────────────;
;	Дополнить STRING до COUNT символом CHAR	;
;────────────────────────────────────────────────────────────────────;
_FILLCHAR PROC	NEAR
	push BP
	mov	BP, SP
	push ES
	les	SI, [BP+4]
	push ES
	push SI
	call _LEN
	cmp	AX, CX	; if Len(S) >= CX
	jae	M1_FILLCHAR_QUIT	; если меньше
	mov	BX, AX
M1_FILLCHAR:
	mov	ES:[SI+BX], DL
	inc	BX
	cmp	BX, CX
	jne	M1_FILLCHAR
	mov	byte ptr ES:[SI+BX], 0
M1_FILLCHAR_QUIT:
	pop	ES
	pop	BP
	ret	4
_FILLCHAR ENDP
;════════════════════════════════════════════════════════════════════;
;	Процедуры и функции для работы с переменными типа string
;════════════════════════════════════════════════════════════════════;
;────────────────────────────────────────────────────────────────────;
;	Возвращает в АХ длину строки	;
;────────────────────────────────────────────────────────────────────;
_LEN PROC NEAR
	push BP
	mov	BP, SP
	push ES
	les	SI, [BP+4]
	sub	BX, BX
M1_LEN:
	mov	AL, ES:[SI+BX]
	cmp	AL, 0
	je	M2_LEN
	inc	BX
	jmp	M1_LEN
M2_LEN:
	mov	AX, BX
	pop	ES
	pop	BP
	ret	4
_LEN ENDP
;────────────────────────────────────────────────────────────────────;
;	Обрезает пробелы слева	;
;────────────────────────────────────────────────────────────────────;
_LTRIM	PROC	NEAR
	push BP
	mov	BP, SP
	push DS
	push ES
	lds	DI, [BP+4]
	les	SI, [BP+8]
	push ES
	push SI
	call _LEN
	cmp	AX, 0
	je	M1_LTRIM
	mov	CX, AX
	sub	BX, BX
	jmp short M2_LTRIM
M3_LTRIM:
	mov	DL, ES:[SI+BX]
	cmp	DL, ' '	; Найти где заканчиваются пробелы
	jne	M4_LTRIM
	dec	CX
	inc	BX
M2_LTRIM:
	cmp	CX, 0
	jne	M3_LTRIM
M4_LTRIM:
	jmp short M5_LTRIM
M6_LTRIM:
	mov	DL, ES:[SI+BX]
	mov	DS:[DI], DL
	dec	CX
	inc	DI
	inc	BX
M5_LTRIM:
	cmp	CX, 0
	jne	M6_LTRIM
M1_LTRIM:
	mov	byte ptr DS:[DI], 0	; добавить маркер конца строки
	pop	ES
	pop	DS
	pop	BP
	ret	8
_LTRIM	ENDP
;────────────────────────────────────────────────────────────────────;
;	Обрезает пробелы справа	;
;────────────────────────────────────────────────────────────────────;
_RTRIM	PROC	NEAR
	push BP
	mov	BP, SP
	push DS
	push ES
	lds	DI, [BP+4]
	les	SI, [BP+8]
	push ES
	push SI
	call _LEN
	mov	BX, AX
	cmp	AX, 0
	je	M1_RTRIM
	mov	CX, AX
	dec	BX
	jmp short M2_RTRIM
M3_RTRIM:
	mov	DL, ES:[SI+BX]
	cmp	DL, ' '	; Найти где заканчиваются пробелы
	jne	M4_RTRIM
	dec	CX
	dec	BX
M2_RTRIM:
	cmp	CX, 0
	jne	M3_RTRIM
M4_RTRIM:
	sub	BX, BX
	jmp short M5_RTRIM
M6_RTRIM:
	mov	DL, ES:[SI+BX]
	mov	DS:[DI+BX], DL
	dec	CX
	inc	BX
M5_RTRIM:
	cmp	CX, 0
	jne	M6_RTRIM
M1_RTRIM:
	mov	byte ptr DS:[DI+BX], 0	; добавить маркер конца строки
	pop	ES
	pop	DS
	pop	BP
	ret	8
_RTRIM	ENDP
;────────────────────────────────────────────────────────────────────;
;Сложение двух строк STRING_OUT=STRING_IN1+STRING_IN2(нельзяS1=S2+S1);
;────────────────────────────────────────────────────────────────────;
_CONCAT	PROC	NEAR
	push BP
	mov	BP, SP
	push DS
	push ES
	lds	SI, [BP+4]
	les	DI, [BP+8]
M1_CONCAT:
	mov	AL, DS:[DI]
	mov	ES:[SI], AL
	cmp	AL, 0
	je	M2_CONCAT
	inc	SI
	inc	DI
	jmp	short M1_CONCAT
M2_CONCAT:
	les	DI, [BP+12]
M3_CONCAT:
	mov	AL, DS:[DI]
	mov	ES:[SI], AL
	cmp	AL, 0
	je	M4_CONCAT
	inc	SI
	inc	DI
	jmp	short M3_CONCAT
M4_CONCAT:
	pop	ES
	pop	DS
	pop	BP
	ret	12
_CONCAT	ENDP
;────────────────────────────────────────────────────────────────────;
;	Удаление подстроки из строки <строка>, <с позиции>, <сколько>	;
;────────────────────────────────────────────────────────────────────;
_DELETE	PROC	NEAR
	push BP
	mov	BP, SP
	push ES
	les	SI, [BP+4]
	push ES
	push SI
	call _LEN
	cmp	AX, DX	; если меньше
	jb	M1_DELETE_QUIT
	mov	BX, DX
	add	BX, CX
	dec	BX
	cmp	AX, BX	; если больше
	ja	M2_DELETE
	mov	BX, DX
	mov	byte ptr ES:[SI+BX-1], 0
	jmp	short M1_DELETE_QUIT
M2_DELETE:
	mov	DI, SI
	add	SI, BX
	add	DI, DX
	dec	DI
	sub	BX, BX
M3_DELETE:
	mov	AL, ES:[SI+BX]
	mov	ES:[DI+BX], AL
	cmp	AL, 0
	je	M1_DELETE_QUIT
	inc	BX
	jmp	short M3_DELETE
M1_DELETE_QUIT:
	pop	ES
	pop	BP
	ret	4
_DELETE	ENDP
;────────────────────────────────────────────────────────────────────;
;	Вставка символа в строку с позиции <символ> <строка> <позиция>	;
;────────────────────────────────────────────────────────────────────;
_INSERT	PROC	NEAR
	push BP
	mov	BP, SP
	push ES
	les	SI, [BP+4]
	push ES
	push SI
	call _LEN
	inc	AX
	cmp	AX, CX	; если меньше
	jb	M1_INSERT_QUIT
	add	SI, CX
	dec	SI
	sub	BX, BX
M1_INSERT:
	mov	AL, ES:[SI+BX]
	mov	ES:[SI+BX], DL
	cmp	AL, 0
	je	M2_INSERT
	mov	DL, AL
	inc	BX
	jmp	short M1_INSERT
M2_INSERT:
	mov	ES:[SI+BX+1], AL
M1_INSERT_QUIT:
	pop	ES
	pop	BP
	ret	4
_INSERT	ENDP
;────────────────────────────────────────────────────────────────────;
;	Присвоение строки STRING_OUT=STRING_IN	;
;────────────────────────────────────────────────────────────────────;
_GIVES	PROC	NEAR
	push BP
	mov	BP, SP
	push DS
	push ES
	lds	SI, [BP+4]
	les	DI, [BP+8]
M1_GIVES:
	mov	AL, DS:[DI]
	mov	ES:[SI], AL
	cmp	AL, 0
	je	M2_GIVES
	inc	SI
	inc	DI
	jmp	short M1_GIVES
M2_GIVES:
	pop	ES
	pop	DS
	pop	BP
	ret	8
_GIVES	ENDP
;════════════════════════════════════════════════════════════════════;
;	Процедуры и функции для работы с файлами
;════════════════════════════════════════════════════════════════════;
;────────────────────────────────────────────────────────────────────;
;	Открыть файл	;
;────────────────────────────────────────────────────────────────────;
_OPENF	PROC NEAR
	mov	AH, 3Dh
	int	21h
	mov	ERROR, 00h
	jnb	ERROR_OPENF
	mov	ERROR, AX
ERROR_OPENF:
	ret
_OPENF	ENDP
;────────────────────────────────────────────────────────────────────;
;	Закрыть файл	;
;────────────────────────────────────────────────────────────────────;
_CLOSEF	PROC NEAR
	mov	AH, 3Eh
	int	21h
	mov	ERROR, 00h
	jnb	ERROR_CLOSEF
	mov	ERROR, AX
ERROR_CLOSEF:
	ret
_CLOSEF	ENDP
;────────────────────────────────────────────────────────────────────;
;	Чтение из файла/устройства	;
;────────────────────────────────────────────────────────────────────;
_READF	PROC NEAR
	push BP
	mov	BP, SP
	push DS
	lds	DX, [BP+4]
	mov	AH, 3Fh
	int	21h
	mov	ERROR, 00h
	jnb	ERROR_READF
	mov	ERROR, AX
ERROR_READF:
	pop	DS
	pop	BP
	ret	4
_READF	ENDP
;────────────────────────────────────────────────────────────────────;
;	Запись в файл/устройство	;
;────────────────────────────────────────────────────────────────────;
_WRITEF	PROC NEAR
	push BP
	mov	BP, SP
	push DS
	lds	DX, [BP+4]
	mov	AH, 40h
	int	21h
	mov	ERROR, 00h
	jnb	ERROR_WRITEF
	mov	ERROR, AX
ERROR_WRITEF:
	pop	DS
	pop	BP
	ret	4
_WRITEF	ENDP
;────────────────────────────────────────────────────────────────────;
;	Изменение позиции для чтения/записи	;
;────────────────────────────────────────────────────────────────────;
_SEEKF	PROC NEAR
	mov	AH, 42h
	mov	AL, 00h	; Offset относ. начала файла
	int	21h
	mov	ERROR, 00h
	jnb	ERROR_SEEKF
	mov	ERROR, AX
ERROR_SEEKF:
	ret
_SEEKF	ENDP
;────────────────────────────────────────────────────────────────────;
;	Определить текущую позицию в файле (DX * 65536) + AX - байт	;
;────────────────────────────────────────────────────────────────────;
_RECNOF	PROC NEAR
	mov	AH, 42h
	mov	CX, 00h	; Смещение
	mov	DX, 00h	; в байтах
	mov	AL, 01h	; Offset относ. текущей поз.
	int	21h
	mov	ERROR, 00h
	jnb	ERROR_RECNOF
	mov	ERROR, AX
ERROR_RECNOF:
	ret
_RECNOF	ENDP
;════════════════════════════════════════════════════════════════════;
;	Утилитные процедуры и функции	;
;════════════════════════════════════════════════════════════════════;
;────────────────────────────────────────────────────────────────────;
;	Рисует прямоугольник	(BOX	db	'┌─┐│┘─└│',0 {если нет 9})	;
;────────────────────────────────────────────────────────────────────;
_BOXDRAW	PROC NEAR
Y1_BOXDRAW	equ	[BP+11]	; координаты прямоугольника
X1_BOXDRAW	equ	[BP+10]
Y2_BOXDRAW	equ	[BP+9]
X2_BOXDRAW	equ	[BP+8]
SI_BOXDRAW	equ	[BP+4]	; шаблон прямоугольника
	push BP
	mov	BP, SP
	push DS
	lds	SI, SI_BOXDRAW	; загрузить DS:SI
	mov	DL, X1_BOXDRAW	; [SI]
	mov	DH, Y1_BOXDRAW
	call _GOTOXY
	mov	CX, 1
	mov	AL, [SI]
	call _WRITEC
	mov	DL, X1_BOXDRAW	; [SI+1]
	inc	DL
	mov	DH, Y1_BOXDRAW
	call _GOTOXY
	sub	CX, CX
	mov	CL, X2_BOXDRAW
	sub	CL, X1_BOXDRAW
	dec	CX
	mov	AL, [SI+1]
	call _WRITEC
	mov	DL, X2_BOXDRAW	; [SI+2]
	mov	DH, Y1_BOXDRAW
	call _GOTOXY
	mov	CX, 1
	mov	AL, [SI+2]
	call _WRITEC
	mov	CL, Y1_BOXDRAW	; CL=Y1_BOXDRAW+1
	inc	CL
	mov	CH, Y2_BOXDRAW	; CH=Y2_BOXDRAW-1
	dec	CH
DO_WHILE_BOXDRAW:	; while CL <= CH
	cmp	CL, CH
	jbe	BEGIN_WHILE_BOXDRAW
	jmp	END_WHILE_BOXDRAW
BEGIN_WHILE_BOXDRAW:
	push CX
	mov	DL, X1_BOXDRAW	; [SI+7]
	mov	DH, CL
	call _GOTOXY
	mov	CX, 1
	mov	AL, [SI+7]
	call _WRITEC
	pop	CX
	cmp	byte ptr [SI+8], 0	; if [SI+8] <> 0
	je	END_IF_BOXDRAW
	push CX
	mov	DL, X1_BOXDRAW	; [SI+8]
	inc	DL
	mov	DH, CL
	call _GOTOXY
	sub	CX, CX
	mov	CL, X2_BOXDRAW
	sub	CL, X1_BOXDRAW
	dec	CX
	mov	AL, [SI+8]
	call _WRITEC
	pop	CX
END_IF_BOXDRAW:
	push CX
	mov	DL, X2_BOXDRAW	; [SI+3]
	mov	DH, CL
	call _GOTOXY
	mov	CX, 1
	mov	AL, [SI+3]
	call _WRITEC
	pop	CX
	inc	CL
	jmp	DO_WHILE_BOXDRAW
END_WHILE_BOXDRAW:
	mov	DL, X1_BOXDRAW	; [SI+6]
	mov	DH, Y2_BOXDRAW
	call _GOTOXY
	mov	CX, 1
	mov	AL, [SI+6]
	call _WRITEC
	mov	DL, X1_BOXDRAW	; [SI+5]
	inc	DL
	mov	DH, Y2_BOXDRAW
	call _GOTOXY
	sub	CX, CX
	mov	CL, X2_BOXDRAW
	sub	CL, X1_BOXDRAW
	dec	CX
	mov	AL, [SI+5]
	call _WRITEC
	mov	DL, X2_BOXDRAW	; [SI+4]
	mov	DH, Y2_BOXDRAW
	call _GOTOXY
	mov	CX, 1
	mov	AL, [SI+4]
	call _WRITEC
	pop	DS
	pop	BP
	ret	8
_BOXDRAW	ENDP
;────────────────────────────────────────────────────────────────────;
;	Запоминает экран в указанных координатах в переменной	;
;────────────────────────────────────────────────────────────────────;
_SAVESCREEN	PROC	NEAR
Y1_SAVESCREEN	equ	[BP+11]	; координаты прямоугольника
X1_SAVESCREEN	equ	[BP+10]
Y2_SAVESCREEN	equ	[BP+9]
X2_SAVESCREEN	equ	[BP+8]
SI_SAVESCREEN	equ	[BP+4]	; адрес указателя
	push BP
	mov	BP, SP
	push DS
	push ES
	lds	SI, SI_SAVESCREEN	; загрузить указатель
	mov	AX, SegmScrn	; загрузить адрес экрана
	mov	ES, AX	; Seg Screen
	sub	AX, AX	; Off=(Y*(MaxTextX+1)+X)*2
	mov	AL, Y1_SAVESCREEN
	sub	CX, CX
	mov	CL, MaxTextX
	inc	CX
	mul	CX
	sub	CX, CX
	mov	CL, X1_SAVESCREEN
	add	AX, CX
	shl	AX, 1	; *2
	mov	DI, AX
	sub	CX, CX	; вспомнить экран
	mov	CL, Y2_SAVESCREEN
	sub	DX, DX
	mov	DL, Y1_SAVESCREEN
	sub	CX, DX
	inc	CX	; CX=Y2-Y1+1
LOOP1_SAVESCREEN:
	push CX
	sub	CX, CX	; вспомнить строку
	mov	CL, X2_SAVESCREEN
	sub	DX, DX
	mov	DL, X1_SAVESCREEN
	sub	CX, DX
	inc	CX	; CX=X2-X1+1
	sub	BX, BX
LOOP2_SAVESCREEN:
	mov	AX, ES:[DI+BX]
	mov	DS:[SI], AX
	inc	BX
	inc	BX
	inc	SI
	inc	SI
	loop LOOP2_SAVESCREEN
	sub	BX, BX	; DI+(MaxTextX+1)*2
	mov	BL, MaxTextX
	inc	BX
	shl	BX, 1	; *2
	add	DI, BX
	pop	CX
	loop LOOP1_SAVESCREEN
	pop	ES
	pop	DS
	pop	BP
	ret	8
_SAVESCREEN	ENDP
;────────────────────────────────────────────────────────────────────;
; Вспоминает экран в указанных координатах из переменной	;
;────────────────────────────────────────────────────────────────────;
_RESTSCREEN	PROC	NEAR
Y1_RESTSCREEN	equ	[BP+11]	; координаты прямоугольника
X1_RESTSCREEN	equ	[BP+10]
Y2_RESTSCREEN	equ	[BP+9]
X2_RESTSCREEN	equ	[BP+8]
SI_RESTSCREEN	equ	[BP+4]
	push BP
	mov	BP, SP
	push DS
	push ES
	lds	SI, SI_RESTSCREEN	; загрузить указатель на выдел. память
	mov	AX, SegmScrn	; загрузить адрес экрана
	mov	ES, AX	; Seg Screen
	sub	AX, AX	; Off=(Y*(MaxTextX+1)+X)*2
	mov	AL, Y1_RESTSCREEN
	sub	CX, CX
	mov	CL, MaxTextX
	inc	CX
	mul	CX
	sub	CX, CX
	mov	CL, X1_RESTSCREEN
	add	AX, CX
	shl	AX, 1	; *2
	mov	DI, AX
	sub	CX, CX	; вспомнить экран
	mov	CL, Y2_RESTSCREEN
	sub	DX, DX
	mov	DL, Y1_RESTSCREEN
	sub	CX, DX
	inc	CX	; CX=Y2-Y1+1
LOOP1_RESTSCREEN:
	push CX
	sub	CX, CX	; вспомнить строку
	mov	CL, X2_RESTSCREEN
	sub	DX, DX
	mov	DL, X1_RESTSCREEN
	sub	CX, DX
	inc	CX	; CX=X2-X1+1
	sub	BX, BX
LOOP2_RESTSCREEN:
	mov	AX, DS:[SI]
	mov	ES:[DI+BX], AX
	inc	BX
	inc	BX
	inc	SI
	inc	SI
	loop LOOP2_RESTSCREEN
	sub	BX, BX	; DI+(MaxTextX+1)*2
	mov	BL, MaxTextX
	inc	BX
	shl	BX, 1	; *2
	add	DI, BX
	pop	CX
	loop LOOP1_RESTSCREEN
	pop	ES
	pop	DS
	pop	BP
	ret	8
_RESTSCREEN	ENDP
;════════════════════════════════════════════════════════════════════;
;	Псевдо-генератор случайных чисел
;════════════════════════════════════════════════════════════════════;
;────────────────────────────────────────────────────────────────────;
;	Собственно псевдо-генератор случайных чисел	;
;────────────────────────────────────────────────────────────────────;
_RANDOMIZE	PROC	NEAR
	mov	AH, 2Ch	; Получить время
	int	21h
	add	DX, CX	; Сек./Сотые доли сек. + Часы/Мин.
	mov	AX, 3	; * 3
	mul	DX	; (Max=21150 * 3)
	mov	Storage, AX	; Заготовка
	ret
_RANDOMIZE	ENDP
;────────────────────────────────────────────────────────────────────;
;	Собственно псевдо-генератор случайных чисел	;
;────────────────────────────────────────────────────────────────────;
_RANDOM	PROC	NEAR
	xor	DX, DX
	mul	Storage
	div	Module
	push AX
	mov	AX, Multiplier
	mul	Storage
	add	AX, Addition
	xor	DX, DX
	div	Module
	mov	Storage, DX
	pop	AX
	ret
Multiplier	dw	25173	; Множитель (25173)
Addition	dw	13849	; Добавка	(13849)
Module	dw	65535	; Модуль	(65536)
Storage	dw	0	; Заготовка
_RANDOM	ENDP
;════════════════════════════════════════════════════════════════════;
;	Для работы с "окружением"	;
;════════════════════════════════════════════════════════════════════;
;────────────────────────────────────────────────────────────────────;
;	Вернуть имя файла и путь загрузки из Env	;
;────────────────────────────────────────────────────────────────────;
_PATHEXEC PROC NEAR
	push BP
	mov	BP, SP
	push DS
	push ES
	mov	AX, CS:[2Ch]	; EnvSeg
	mov	ES, AX
	sub	SI, SI
DO_WHILE1_PATHEXEC:
	cmp	byte ptr ES:[SI], 0
	je	BEGIN1_WHILE1_PATHEXEC
	inc	SI
	jmp	DO_WHILE1_PATHEXEC
BEGIN1_WHILE1_PATHEXEC:
	inc	SI
	cmp	byte ptr ES:[SI], 0
	je	END_WHILE1_PATHEXEC
	jmp	DO_WHILE1_PATHEXEC
END_WHILE1_PATHEXEC:
	add	SI, 3
	lds	DI, [BP+4]
DO_WHILE2_PATHEXEC:
	mov	AL, ES:[SI]
	mov	DS:[DI], AL
	cmp	byte ptr ES:[SI], 0
	je	END_WHILE2_PATHEXEC
	inc	SI
	inc	DI
	jmp	DO_WHILE2_PATHEXEC
END_WHILE2_PATHEXEC:
	pop	ES
	pop	DS
	pop	BP
	ret	4
_PATHEXEC ENDP
;
MASMLIB_END	LABEL	BYTE	; Вектор конца библиотеки
;
CODE	ENDS
	END