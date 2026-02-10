;───21.05.91──────────────────────────── Автор: Конюхов Д.Л.─────────;
;                                                                    ;
;    Программа шифровальщик CIPHER.ASM                               ;
;                                                                    ;
;────────────────────────────────────────────────────────────────────;
;───────────── Microsoft (R) Macro Assembler  Version 4.0 ───────────;
;────────────────────────────────────────────────────────────────────;
;
;────────────────────────────────────────────────────────────────────;
;	Макрокоманды и константы	;
;────────────────────────────────────────────────────────────────────;
;
INCLUDE CIPHEM.INC
INCLUDE CIPHEMAC.INC
INCLUDE CIPHEE.INC
INCLUDE CONSTLIB.INC
INCLUDE CIPHEC.INC
;
;────────────────────────────────────────────────────────────────────;
;	Начало программы	;
;────────────────────────────────────────────────────────────────────;
;
CODE SEGMENT
	org	80h	; Смещение в PSP
LEN_PARAM	label	byte	; длины строки параметров
DTA	label	byte	; Умалчиваемый DTA
	org	81h	; Смещение в PSP
PARAM_STR	label	byte	; строки параметров
	org	100h	; Для преобразования в COM файл
	ASSUME CS:CODE, DS:CODE	; Установка сегментных регистров
BEGIN:	jmp	START	; К началу программы
;────────────────────────────────────────────────────────────────────;
;	Переменные резидентной части	;
;────────────────────────────────────────────────────────────────────;
;
	OldPosCursor	dw	?	; Поз. курсора
	OldTypCursor	dw	?	; Тип курсора
	OldScreen	equ	MASMLIB_END+7168	; Копия экрана
; Переменные каталога
	Mould	db	'*.*',10 dup(0)	; шаблон поиска
	dMould	db 13 dup(?)	;
	DirMould	db	'*.*', 0	; шаблон поиска dir
	Path	db	LenPath dup(?)	; путь поиска
	Dir	equ	MASMLIB_END	; Буфер каталога
	DoneDir	db	TRUE	; Цикл Dir
	DoneFile	db	TRUE	; Цикл File
	DoneInst	db	?	; Перем. цикла Install
	FideDir	db	FALSE	; TRUE, если надо сортировать
	Count	dw	?	; количество прочитанных файлов
	Dount	dw	?	; текущий индекс Dir
	PozY	db	?	; текущий Y
; Файловые переменные
	NameFile	db	LenPath dup(?)	; Имя файла
	Fi	dw	?	; Слово доступа к файлу
	Fb	db	MaxBuffer dup(?)	; Буфер файла
	dFb	db	MaxBuffer dup(?)	; Дубль буфера файла
	result	dw	?	; Количество считаных байтов
	Nz	dd	?	; Номер записи
; Переменные сортировки
	DirX_QuickSort	equ	Fb
; Сообщения
        MSGCIPHER_ON    db      'Шифровка  ', 0
	MSGCIPHER_DE	db	'Дешифровка', 0
	MSGSORT_ON	db	'вкл. ', 0
	MSGSORT_OFF	db	'выкл.', 0
	MSGESCQUIT	db	'ESC-Выход', 0
	MSGESCBREAK	db	' ESC - Отмена ',0
	MSGNAMEFILE	db	'Файл: ',0
	MSGTUSOV	db	' Перетусовать ключи? ',0
	MSGTUSING	db	' Тусую... ',0
	MSGSTOP	db	' Стоп... Любая клавиша... ',0
	MSGSAVET	db	' Сохранить? ',0
	MSGSAVING	db	' Сохраняю... ',0
        MSGERRORCIPHER  db 'Файл или диск защищен от записи! Нажмите ESC...',0
	MSGERROR1	db ' Нужен файл ',0
	MSGERROR2	db ' Это не Ваш ',0
	MSGTREET	db ' ... ',0
	MSGINSTALL	db ' Настройка CIPHER ',0
	MSGWPAR	db	' Вводите пароль: ',0
; Титул
	INCLUDE CIPHET.INC
; Утилитные переменные и константы
	Ch1	db	?
	Ch2	db	?
	iib	db	?
	jjb	db	?
	iw	dw	?
	jw	dw	?
	BOX	db	'┌─┐│┘─└│ ',0
; Переменные шифратора/дешифратора
	Ciphe	db	TRUE	; Шифровать/Дешифровать
	Multi	dw	MaxBuffer dup(?)	; Дубль ключей
	INCLUDE CIPHEK.INC	; Ключи
; Пароль
        Parole  db      '    ', 0
; Имя программы
	ProgName	db	'CIPHER.COM',0
; Переменные проверок
	call_int21	db FALSE	; FALSE - INT21 не вызвана, TRUE - вызвана
	call_int09	db FALSE	; FALSE - INT09 не вызвана, TRUE - вызвана
	presence	dw 4376h	; код присутствия
;────────────────────────────────────────────────────────────────────;
;	Эта подпрограмма управляет вызовом прерывания 09h	;
;────────────────────────────────────────────────────────────────────;
_INT09	PROC	FAR	; Начало подпрограммы
	ASSUME CS:CODE, DS:nothing, ES:nothing	; Установка сегментных регистров
	pushf	; для инструкции IRET = BIOS
	db	9Ah	; первый байт инструкции CALL FAR
old9o dw	?	; сюда при загрузку занесем смещение
old9s dw	?	; а сюда - сегмент программы BIOS INT 09
	push AX	; Сохранение регистра AX
	mov	AH, 02h	; Соостояние клавиатуpы
	int	16h	; биты - 0...7
	and	AL, 0Ah	; Alt+LeftShift
	cmp	AL, 0Ah	; --//--
	pop	AX	; Восстановление регистра AX
	jz	DO_POP	; кнопка вызова
BREAK_DO_POP:
	iret	; Возврат из прерывания
DO_POP:
	cmp	CS:call_int09, TRUE	; проверка, вызвана ли подпрограмма _INT09
	je	BREAK_DO_POP
	cmp	CS:call_int21, TRUE	; проверка, вызвана ли подпрограмма _INT21
	je	BREAK_DO_POP
	mov	CS:call_int09, TRUE	; _INT09 вызвана
	pushf
	push AX
	push BX
	push CX
	push DX
	push DS
	push ES
	push BP
	push SI
	push DI
;
	sti	; разрешить прерывания
	mov	AX, CS	; Загрузить CS
	mov	DS, AX	; подготовим сегмент DS
	mov	ES, AX	; --//-- ES
	call _RUNDIR	; Собственно программа
;
	pop	DI
	pop	SI
	pop	BP
	pop	ES
	pop	DS
	pop	DX
	pop	CX
	pop	BX
	pop	AX
	popf
	mov	CS:call_int09, FALSE	; _INT09 не вызвана
	iret	; Возврат из прерывания
_INT09	ENDP	; Конец	подпрограммы
;────────────────────────────────────────────────────────────────────;
;	Эта подпрограмма управляет вызовом прерывания 21h	;
;────────────────────────────────────────────────────────────────────;
_INT21	PROC	FAR
	ASSUME CS:CODE, DS:nothing, ES:nothing
	sti
	cmp	AH, 0Ah
	jne	END_IF1_INT21
	push CX
NEW_LOOP_INT21:
	mov	CX, 1000
LOOP_INT21:
	loop LOOP_INT21
	mov	AH, 01h
	int	16h
	je	NEW_LOOP_INT21
	pop	CX
	mov	AH, 0Ah
	jmp	short END_IF2_INT21
END_IF1_INT21:
	or	AH, AH
	jnz	END_IF2_INT21
	mov	AH, 4Ch
END_IF2_INT21:
	mov	CS:call_int21, 1
	pushf
	db	9Ah
	old21o dw	?
	old21s dw	?
	mov	CS:call_int21, 0
	ret	2
_INT21	ENDP
;────────────────────────────────────────────────────────────────────;
;	Блок подпрограмм	;
;────────────────────────────────────────────────────────────────────;
;
;────────────────────────────────────────────────────────────────────;
_RUNDIR	PROC	NEAR
	INITDISPLAY	; инициализиовать дисплей
	cmp	RegmScrn, 2	; if RegmScrn <> (80*25) or RegmScrn <> (80*25)
	je	END_IFrs_RUNDIR
	cmp	RegmScrn, 3
	je	END_IFrs_RUNDIR
	ret	; вернуться
END_IFrs_RUNDIR:
	call ReadParole	; if not ReadParole
	cmp	AL, TRUE
	je	END_IFpr_RUNDIR
	ret	; вернуться
END_IFpr_RUNDIR:
	WHEREXY	; Где позиция и тип курсора?
	mov	OldPosCursor, DX	; Запомнить позицию курсора
	mov	OldTypCursor, CX	; Запомнить тип курсора
	SETCURSOR NoCursor	; Убрать курсор
	SAVESCREEN BeginX-1,0,BeginX+48,24,OldScreen
	cld	; Положить (DF) = 0 для движения вправо
	call DrawTitle	; Титул
	SETDTA DTA	; DTA
	GETDIR Path	; Текущий каталог
	mov	DoneDir, TRUE
DO_WHILE1_RUNDIR:	; do while1
	cmp	DoneDir, TRUE
	je	BEGIN_WHILE1_RUNDIR
	jmp	END_WHILE1_RUNDIR
BEGIN_WHILE1_RUNDIR:
	call DrawPath
	SETCOLOR DIRCOLOR	; цвет
	SCROLLUP 0,BeginX,BeginY,EndX,EndY
	call FindDir
	cmp	FideDir, TRUE	; if FideDir
	jne	END_IF2_RUNDIR
	call SortFiles
END_IF2_RUNDIR:	; endif
	cmp	Count, NOFILES	; if Count <> NOFILES
	je	END_IF3_RUNDIR
	mov	Dount, 0
	SETCOLOR DIRCOLOR	; цвет
	call SetBoxFilesUP
END_IF3_RUNDIR:	; endif
	mov	Dount, 0
	mov	PozY, BeginY
	mov	DoneFile, TRUE
DO_WHILE2_RUNDIR:	; do while2
	cmp	DoneFile, TRUE
	je	BEGIN_WHILE2_RUNDIR
	jmp	END_WHILE2_RUNDIR
BEGIN_WHILE2_RUNDIR:
	SETCOLOR FILECOLOR
	call DirWriteXY
	READKEY
	mov	Ch1, AL
	mov	Ch2, AH
	SETCOLOR DIRCOLOR
	call DirWriteXY
	cmp	Ch1, NULLKEY	; do case1
	je	BEGIN1_CASE1_RUNDIR
	jmp	M1_CASE1_RUNDIR
BEGIN1_CASE1_RUNDIR:
	cmp	Ch2, UPKEY	; do case2
	jne	M1_CASE2_RUNDIR
	call DoUPKEY
	jmp	END_CASE2_RUNDIR
M1_CASE2_RUNDIR:
	cmp	Ch2, DOWNKEY
	jne	M2_CASE2_RUNDIR
	call DoDNKEY
	jmp	END_CASE2_RUNDIR
M2_CASE2_RUNDIR:
	cmp	Ch2, HOMEKEY
	jne	M3_CASE2_RUNDIR
	call DoHOMEKEY
	jmp	END_CASE2_RUNDIR
M3_CASE2_RUNDIR:
	cmp	Ch2, ENDKEY
	jne	M4_CASE2_RUNDIR
	call DoENDKEY
	jmp	END_CASE2_RUNDIR
M4_CASE2_RUNDIR:
	cmp	Ch2, PGUPKEY
	jne	M5_CASE2_RUNDIR
	call DoPGUPKEY
	jmp	END_CASE2_RUNDIR
M5_CASE2_RUNDIR:
	cmp	Ch2, PGDNKEY
	jne	M6_CASE2_RUNDIR
	call DoPGDNKEY
	jmp	END_CASE2_RUNDIR
M6_CASE2_RUNDIR:
	cmp	Ch2, F1KEY
	jne	M7_CASE2_RUNDIR
	call REGIMCIPHER
	jmp	END_CASE2_RUNDIR
M7_CASE2_RUNDIR:
	cmp	Ch2, F2KEY
	jne	M8_CASE2_RUNDIR
	call DRIVEDISK
	jmp	END_CASE2_RUNDIR
M8_CASE2_RUNDIR:
	cmp	Ch2, F3KEY
	jne	M9_CASE2_RUNDIR
	call INPMOULD
	jmp	END_CASE2_RUNDIR
M9_CASE2_RUNDIR:
	cmp	Ch2, F4KEY
	jne	M10_CASE2_RUNDIR
	call VIEWFILE
	jmp	END_CASE2_RUNDIR
M10_CASE2_RUNDIR:
	cmp	Ch2, F5KEY
	jne	M11_CASE2_RUNDIR
	call REGIMSORT
	jmp	END_CASE2_RUNDIR
M11_CASE2_RUNDIR:
	cmp	Ch2, F7KEY
	jne	M12_CASE2_RUNDIR
	call ALLCIPHER
	jmp	END_CASE2_RUNDIR
M12_CASE2_RUNDIR:
	cmp	Ch2, F9KEY
	jne	END_CASE2_RUNDIR
	call NASTROIKA
END_CASE2_RUNDIR:	; endcase2
	jmp	END_CASE1_RUNDIR
M1_CASE1_RUNDIR:
	cmp	Ch1, CRKEY
	jne	M2_CASE1_RUNDIR
	call DoCRKEY
	jmp	END_CASE1_RUNDIR
M2_CASE1_RUNDIR:
	cmp	Ch1, ESCKEY
	jne	END_CASE1_RUNDIR
	mov	DoneDir, FALSE
	mov	DoneFile, FALSE
END_CASE1_RUNDIR:	; endcase1
	jmp	DO_WHILE2_RUNDIR
END_WHILE2_RUNDIR:	; endwhile2
	jmp	DO_WHILE1_RUNDIR
END_WHILE1_RUNDIR:	; endwhile1
	RESTSCREEN BeginX-1,0,BeginX+48,24,OldScreen
	SETCURSOR OldTypCursor ; Вспомнить тип курсора
	mov DX, OldPosCursor	; Вспомнить позицию курсора
	GOTOXY	; --//--
	ret
_RUNDIR ENDP
;────────────────────────────────────────────────────────────────────;
Parole0	db	' '	;
;────────────────────────────────────────────────────────────────────;
DrawTitle PROC	NEAR
	SETCOLOR	TITLCOLOR
	PICTURET	BeginX-1,0,TitlePic	; Титул
	call WRITECIPHER	; Пишет режим шифровки/дешифровки
	call WRITESORT	; Пишет режим сортироки
	ret
DrawTitle ENDP
;────────────────────────────────────────────────────────────────────;
DrawPath	PROC	NEAR
	SETCOLOR PATHCOLOR
	SCROLLUP 0,BeginX,1,BeginX+47,1
	CONCAT	NameFile, Path, Mould
	LEN	NameFile
	cmp	AX, BeginX+47-BeginX+1	; if LEN <= BeginX+47-BeginX+1
	jbe	END_IF1_RUNDIR
	DELETE NameFile,4,LenPath
	FILLCHAR	'.', NameFile, 6
	CONCAT	NameFile, NameFile, Path
	CONCAT	NameFile, NameFile, Mould
	LEN	NameFile
	sub	AX, BeginX+47-BeginX+1
	DELETE NameFile, 7, AX
END_IF1_RUNDIR:
	WRITESXY BeginX, 1, NameFile
	ret
DrawPath	ENDP
;────────────────────────────────────────────────────────────────────;
RestTitle	PROC	NEAR
	call	DrawTitle
	call	DrawPath
	cmp	Count, NOFILES	; if Count <> NOFILES
	je	END_IF_RestPath
	push	Dount	; сохр. Dount
	mov	AL, PozY
	sub	AL, BeginY
	sub	AH, AH
	sub	Dount, AX
	SETCOLOR	DIRCOLOR
	call	SetBoxFilesUP
	pop	Dount	; вост. Dount
END_IF_RestPath:
	ret
RestTitle	ENDP
;────────────────────────────────────────────────────────────────────;
FindDir PROC	NEAR
	mov	Count, 0
	CONCAT	NameFile, Path, DirMould
	FINDFIRST NameFile, 10h	; Найти первый каталог (10h)
DO_WHILE1_FindDir:	; while ERROR = 0.and.Count < MaxDirSize
	cmp	ERROR, 0
	je	BEGIN1_WHILE1_FindDir
	jmp	END_WHILE1_FindDir
BEGIN1_WHILE1_FindDir:
	cmp	Count, MaxDirSize
	jb	BEGIN2_WHILE1_FindDir
	jmp	END_WHILE1_FindDir
BEGIN2_WHILE1_FindDir:
	cmp	byte ptr DTA[15h], Directory	; if DTAAttr = Directory
	je	THEN_IF1_FindDir
	jmp	END_IF1_FindDir
THEN_IF1_FindDir:
	cmp	word ptr DTA[1Eh], 2Eh	; if DTAFileName <> '.',0
	jne	THEN_IF2_FindDir
	jmp	END_IF2_FindDir
THEN_IF2_FindDir:
	cmp	word ptr DTA[1Eh], '..'	; if DTAFileName <> '..'
	jne	ELSE_IF3_FindDir
	INSERT	'\', DTA[1Eh], 3
	jmp	END_IF3_FindDir
ELSE_IF3_FindDir:
	INSERT	'\', DTA[1Eh], 1
END_IF3_FindDir:
	call MOVEFILES
END_IF2_FindDir:
END_IF1_FindDir:
	FINDNEXT	; Найти следующий каталог
	jmp	DO_WHILE1_FindDir
END_WHILE1_FindDir:
	CONCAT	NameFile, Path, Mould
	FINDFIRST NameFile, 06h	; Найти первый файл (06h)
DO_WHILE2_FindDir:	; while ERROR = 0.and.Count < MaxDirSize
	cmp	ERROR, 0
	je	BEGIN1_WHILE2_FindDir
	jmp	END_WHILE2_FindDir
BEGIN1_WHILE2_FindDir:
	cmp	Count, MaxDirSize
	jb	BEGIN2_WHILE2_FindDir
	jmp	END_WHILE2_FindDir
BEGIN2_WHILE2_FindDir:
	call MOVEFILES
	FINDNEXT	; Найти следующий файл
	jmp	DO_WHILE2_FindDir
END_WHILE2_FindDir:
	dec	Count
	ret
FindDir ENDP
;────────────────────────────────────────────────────────────────────;
MOVEFILES	PROC	NEAR
	FILLCHAR	' ', DTA[1Eh], 12
	MINDEX	DI, Count, LenDir
	mov	AL, DTA[15h]
	mov	Dir[DI], AL
	MOVEMEM	DTA[1Eh],Dir[DI+1],LenDir-1
	inc	Count
	ret
MOVEFILES	ENDP
;────────────────────────────────────────────────────────────────────;
Parole1	db	' '	;
;────────────────────────────────────────────────────────────────────;
LessName	PROC	NEAR
DirX_LessName equ [BP+4]
DirY_LessName equ [BP+8]
	push BP
	mov	BP, SP
	push DS
	push ES
	lds	SI, DirX_LessName
	inc	SI
	les	DI, DirY_LessName
	inc	DI
	mov	CX, LenDir-1
	repe	cmpsb	; if DirX < DirY
	jae	ELSE_IF_LessName
	mov	AL, TRUE	; then TRUE
	jmp	END_IF_LessName
ELSE_IF_LessName:
	mov	AL, FALSE	; else FALSE
END_IF_LessName:
	pop	ES
	pop	DS
	pop	BP
	ret	8
LessName	ENDP
;────────────────────────────────────────────────────────────────────;
SortFiles	PROC	NEAR
	cmp	Count, NOFILES	; if Count <> NOFILES
	je	END_IF_SortFiles
	QUICKSORT	0, Count
END_IF_SortFiles:
	ret
SortFiles	ENDP
;────────────────────────────────────────────────────────────────────;
_QuickSort	PROC	NEAR
L_QuickSort equ [BP+4]
R_QuickSort equ [BP+6]
	push BP
	mov	BP, SP
	mov	AX, L_QuickSort	; iw=L
	mov	iw, AX
	mov	AX, R_QuickSort	; jw=R
	mov	jw, AX
	mov	CX, L_QuickSort	; (L + R) div 2
	add	CX, R_QuickSort
	shr	CX, 1
	MINDEX	SI, CX, LenDir ; X=Dir[(L + R) div 2]
	MOVEMEM Dir[SI],DirX_QuickSort,LenDir
REPEAT_QuickSort:
DO_WHILE1_QuickSort:	; while Less(Dir[I], X) do Inc(I);
	MINDEX	SI, iw, LenDir	; Dir[I]
	LESS Dir[SI], DirX_QuickSort
	cmp	AL, TRUE
	je	BEGIN_WHILE1_QuickSort
	jmp	END_WHILE1_QuickSort
BEGIN_WHILE1_QuickSort:
	inc	iw
	jmp	DO_WHILE1_QuickSort
END_WHILE1_QuickSort:
DO_WHILE2_QuickSort:	; while Less(X, Dir[J]) do Dec(J);
	MINDEX	SI, jw, LenDir	; Dir[J]
	LESS DirX_QuickSort, Dir[SI]
	cmp	AL, TRUE
	je	BEGIN_WHILE2_QuickSort
	jmp	END_WHILE2_QuickSort
BEGIN_WHILE2_QuickSort:
	dec	jw
	jmp	DO_WHILE2_QuickSort
END_WHILE2_QuickSort:
	mov	AX, iw	; if I <= J
	cmp	AX, jw
	jle	THEN_IF1_QuickSort
	jmp	END_IF1_QuickSort
THEN_IF1_QuickSort:
	MINDEX	SI, iw, LenDir	; Y=Dir[I]
	MINDEX	DI, jw, LenDir	; Dir[I]=Dir[J]
	XCHGMEM Dir[SI],Dir[DI],LenDir ; Dir[J]=Y
	inc	iw
	dec	jw
END_IF1_QuickSort:
	mov	AX, iw	; until I > J
	cmp	AX, jw
	jg	UNTIL_QuickSort
	jmp	REPEAT_QuickSort
UNTIL_QuickSort:
	mov	AX, L_QuickSort	; if L < J
	cmp	AX, jw
	jl	THEN_IF2_QuickSort
	jmp	END_IF2_QuickSort
THEN_IF2_QuickSort:
	QUICKSORT	L_QuickSort, jw
END_IF2_QuickSort:
	mov	AX, iw	; if I < R
	cmp	AX, R_QuickSort
	jl	THEN_IF3_QuickSort
	jmp	END_IF3_QuickSort
THEN_IF3_QuickSort:
	QUICKSORT	iw, R_QuickSort
END_IF3_QuickSort:
	pop	BP
	ret	4
_QuickSort	ENDP
;────────────────────────────────────────────────────────────────────;
Parole2	db	' '	;
;────────────────────────────────────────────────────────────────────;
DirWriteXY	PROC	NEAR
	cmp	Count, NOFILES	; if Count <> NOFILES
	je	END_IF_DirWriteXY
	MINDEX	SI, Dount, LenDir
	WRITESXY	BeginX,PozY,Dir[SI+1]	; индекс на F.Name
END_IF_DirWriteXY:
	ret
DirWriteXY	ENDP
;────────────────────────────────────────────────────────────────────;
SetBoxFilesUP	PROC	NEAR
	SCROLLUP	0,BeginX,BeginY,EndX,EndY
	mov	iib, BeginY
DO_WHILE_SetBoxFilesUP:	; while iib <= EndY.and.Dount <= Count
	cmp	iib, EndY
	jbe	BEGIN1_WHILE_SetBoxFilesUP
	jmp	END_WHILE_SetBoxFilesUP
BEGIN1_WHILE_SetBoxFilesUP:
	mov	AX, Count
	cmp	Dount, AX
	jbe	BEGIN2_WHILE_SetBoxFilesUP
	jmp	END_WHILE_SetBoxFilesUP
BEGIN2_WHILE_SetBoxFilesUP:
	MINDEX	SI, Dount, LenDir
	WRITESXY	BeginX, iib, Dir[SI+1]	; индекс на F.Name
	inc	iib
	inc	Dount
	jmp	DO_WHILE_SetBoxFilesUP
END_WHILE_SetBoxFilesUP:
	dec	Dount
	ret
SetBoxFilesUP	ENDP
;────────────────────────────────────────────────────────────────────;
SetBoxFilesDN	PROC	NEAR
	SCROLLDN	0,BeginX,BeginY,EndX,EndY
	mov	iib, EndY
DO_WHILE_SetBoxFilesDN:	; while iib >= BeginY.and.Dount >= 0
	cmp	iib, BeginY
	jae	BEGIN1_WHILE_SetBoxFilesDN
	jmp	END_WHILE_SetBoxFilesDN
BEGIN1_WHILE_SetBoxFilesDN:
	cmp	Dount, 0
	jae	BEGIN2_WHILE_SetBoxFilesDN
	jmp	END_WHILE_SetBoxFilesDN
BEGIN2_WHILE_SetBoxFilesDN:
	MINDEX	SI, Dount, LenDir
	WRITESXY	BeginX, iib, Dir[SI+1]	; индекс на F.Name
	dec	iib
	dec	Dount
	jmp	DO_WHILE_SetBoxFilesDN
END_WHILE_SetBoxFilesDN:
	inc	Dount
	ret
SetBoxFilesDN	ENDP
;────────────────────────────────────────────────────────────────────;
DoUPKEY	PROC	NEAR
	cmp	Dount, 0	; if Dount <> 0.and.Count <> NOFILES
	je	END_IF1_DoUPKEY
	cmp	Count, NOFILES
	je	END_IF1_DoUPKEY
	dec	Dount
	cmp	PozY, BeginY	; if PozY <> BeginY
	jne	THEN_IF2_DoUPKEY
	jmp	ELSE_IF2_DoUPKEY
THEN_IF2_DoUPKEY:
	dec	PozY
	jmp	END_IF2_DoUPKEY
ELSE_IF2_DoUPKEY:
	SCROLLDN	1,BeginX,BeginY,EndX,EndY
END_IF2_DoUPKEY:
END_IF1_DoUPKEY:
	ret
DoUPKEY	ENDP
;────────────────────────────────────────────────────────────────────;
DoDNKEY	PROC	NEAR
	mov	AX, Count
	cmp	Dount, AX	; if Dount <> Count.and.Count <> NOFILES
	je	END_IF1_DoDNKEY
	cmp	Count, NOFILES
	je	END_IF1_DoDNKEY
	inc	Dount
	cmp	PozY, EndY	; if PozY <> EndY
	jne	THEN_IF2_DoDNKEY
	jmp	ELSE_IF2_DoDNKEY
THEN_IF2_DoDNKEY:
	inc	PozY
	jmp	END_IF2_DoDNKEY
ELSE_IF2_DoDNKEY:
	SCROLLUP	1,BeginX,BeginY,EndX,EndY
END_IF2_DoDNKEY:
END_IF1_DoDNKEY:
	ret
DoDNKEY	ENDP
;────────────────────────────────────────────────────────────────────;
DoPGUPKEY	PROC	NEAR
	cmp	Dount, 0	; if Dount <> 0.and.Count <> NOFILES
	jne	THEN1_IF1_DoPGUPKEY
	jmp	END_IF1_DoPGUPKEY
THEN1_IF1_DoPGUPKEY:
	cmp	Count, NOFILES
	jne	THEN2_IF1_DoPGUPKEY
	jmp	END_IF1_DoPGUPKEY
THEN2_IF1_DoPGUPKEY:
	cmp	PozY, BeginY	; if PozY = BeginY
	je	THEN_IF2_DoPGUPKEY
	jmp	ELSE_IF2_DoPGUPKEY
THEN_IF2_DoPGUPKEY:
	mov	AX, EndY	; if (EndY-BeginY) < (Dount)
	mov	BX, BeginY
	sub	AX, BX
	mov	BX, Dount
	cmp	AX, BX
	jb	THEN_IF3_DoPGUPKEY
	jmp	ELSE_IF3_DoPGUPKEY
THEN_IF3_DoPGUPKEY:
	call SetBoxFilesDN
	jmp	END_IF3_DoPGUPKEY
ELSE_IF3_DoPGUPKEY:
	mov	Dount, 0
	call SetBoxFilesUP
	mov	Dount, 0
END_IF3_DoPGUPKEY:
	jmp	END_IF2_DoPGUPKEY
ELSE_IF2_DoPGUPKEY:
	sub	AX, AX	; if (PozY-BeginY) < (Dount)
	mov	AL, PozY
	mov	BX, BeginY
	sub	AX, BX
	mov	BX, Dount
	cmp	AX, BX
	jb	THEN_IF4_DoPGUPKEY
	jmp	ELSE_IF4_DoPGUPKEY
THEN_IF4_DoPGUPKEY:
	mov	AX, Dount
	sub	BX, BX
	mov	BL, PozY
	sub	AX, BX
	add	AX, BeginY
	mov	Dount, AX
	mov	PozY, BeginY
	jmp	END_IF4_DoPGUPKEY
ELSE_IF4_DoPGUPKEY:
	mov	PozY, BeginY
	mov	Dount, 0
END_IF4_DoPGUPKEY:
END_IF2_DoPGUPKEY:
END_IF1_DoPGUPKEY:
	ret
DoPGUPKEY	ENDP
;────────────────────────────────────────────────────────────────────;
DoPGDNKEY	PROC	NEAR
	mov	AX, Count
	cmp	Dount, AX	; if Dount <> Count.and.Count <> NOFILES
	jne	THEN1_IF1_DoPGDNKEY
	jmp	END_IF1_DoPGDNKEY
THEN1_IF1_DoPGDNKEY:
	cmp	Count, NOFILES
	jne	THEN2_IF1_DoPGDNKEY
	jmp	END_IF1_DoPGDNKEY
THEN2_IF1_DoPGDNKEY:
	cmp	PozY, EndY	; if PozY = EndY
	je	THEN_IF2_DoPGDNKEY
	jmp	ELSE_IF2_DoPGDNKEY
THEN_IF2_DoPGDNKEY:
	mov	AX, EndY	; if (EndY-BeginY) < (Count-Dount)
	mov	BX, BeginY
	sub	AX, BX
	mov	BX, Count
	sub	BX, Dount
	cmp	AX, BX
	jb	THEN_IF3_DoPGDNKEY
	jmp	ELSE_IF3_DoPGDNKEY
THEN_IF3_DoPGDNKEY:
	call SetBoxFilesUP
	jmp	END_IF3_DoPGDNKEY
ELSE_IF3_DoPGDNKEY:
	mov	AX, Count
	mov	Dount, AX
	call SetBoxFilesDN
	mov	AX, Count
	mov	Dount, AX
END_IF3_DoPGDNKEY:
	jmp	END_IF2_DoPGDNKEY
ELSE_IF2_DoPGDNKEY:
	sub	BX, BX	; if (EndY-PozY) < (Count-Dount)
	mov	BL, PozY
	mov	AX, EndY
	sub	AX, BX
	mov	BX, Count
	sub	BX, Dount
	cmp	AX, BX
	jb	THEN_IF4_DoPGDNKEY
	jmp	ELSE_IF4_DoPGDNKEY
THEN_IF4_DoPGDNKEY:
	mov	AX, Dount
	sub	BX, BX
	mov	BL, PozY
	sub	AX, BX
	add	AX, EndY
	mov	Dount, AX
	mov	PozY, EndY
	jmp	END_IF4_DoPGDNKEY
ELSE_IF4_DoPGDNKEY:
	mov	AX, Count
	sub	AX, Dount
	sub	BX, BX
	mov	BL, PozY
	add	AX, BX
	mov	PozY, AL
	mov	AX, Count
	mov	Dount, AX
END_IF4_DoPGDNKEY:
END_IF2_DoPGDNKEY:
END_IF1_DoPGDNKEY:
	ret
DoPGDNKEY	ENDP
;────────────────────────────────────────────────────────────────────;
DoHOMEKEY	PROC	NEAR
	cmp	Dount, 0	; if Dount <> 0.and.Count <> NOFILES
	je	END_IF1_DoHOMEKEY
	cmp	Count, NOFILES
	je	END_IF1_DoHOMEKEY
	mov	Dount, 0	; Dount=0
	mov	AX, EndY	; AX=EndY-BeginY
	sub	AX, BeginY
	cmp	AX, Count	; if (EndY-BeginY) < Count
	jb	THEN_IF2_DoHOMEKEY
	jmp	END_IF2_DoHOMEKEY
THEN_IF2_DoHOMEKEY:
	call SetBoxFilesUP
	mov	Dount, 0	; Dount=0
END_IF2_DoHOMEKEY:
	mov	PozY, BeginY	; PozY=BeginY
END_IF1_DoHOMEKEY:
	ret
DoHOMEKEY	ENDP
;────────────────────────────────────────────────────────────────────;
DoENDKEY	PROC	NEAR
	mov	AX, Count
	cmp	Dount, AX	; if Dount <> Count.and.Count <> NOFILES
	je	END_IF1_DoENDKEY
	cmp	Count, NOFILES
	je	END_IF1_DoENDKEY
	mov	Dount, AX	; Dount:=Count
	mov	AX, EndY	; AX=EndY-BeginY
	sub	AX, BeginY
	cmp	AX, Count	; if (EndY-BeginY) < Count
	jb	THEN_IF2_DoENDKEY
	jmp	ELSE_IF2_DoENDKEY
THEN_IF2_DoENDKEY:
	call SetBoxFilesDN
	mov	AX, Count	; Dount:=Count
	mov	Dount, AX
	mov	PozY, EndY	; PozY:=EndY
	jmp	END_IF2_DoENDKEY
ELSE_IF2_DoENDKEY:
	mov	AX, Count	; PozY := BeginY+Count
	add	AX, BeginY
	mov	PozY, AL
END_IF2_DoENDKEY:
END_IF1_DoENDKEY:
	ret
DoENDKEY	ENDP
;────────────────────────────────────────────────────────────────────;
DoCRKEY	PROC	NEAR
	cmp	Count, NOFILES	; if Count <> NOFILES
	jne	THEN_IF1_DoCRKEY
	jmp	END_IF1_DoCRKEY
THEN_IF1_DoCRKEY:
	MINDEX	SI, Dount, LenDir
	cmp	byte ptr Dir[SI], Directory ; if F.Attr = Directory
	je	THEN_IF2_DoCRKEY
	jmp	ELSE_IF2_DoCRKEY
THEN_IF2_DoCRKEY:
	call _NEWDIR
	jmp	END_IF2_DoCRKEY
ELSE_IF2_DoCRKEY:
	call _CIPHER
END_IF2_DoCRKEY:
END_IF1_DoCRKEY:
	ret
DoCRKEY	ENDP
;────────────────────────────────────────────────────────────────────;
Parole3	db	' '	;
;────────────────────────────────────────────────────────────────────;
_NEWDIR	PROC	NEAR
	MINDEX	SI, Dount, LenDir
	cmp	word ptr Dir[SI+1], '..'	; if F.Name = '..'
	je	THEN_IF1_NEWDIR
	jmp	ELSE_IF1_NEWDIR
THEN_IF1_NEWDIR:
	LEN	Path	; убрать имя последнего каталога
	mov	DI, AX
	dec	DI
	mov	byte ptr Path[DI], 0
DO_WHILE1_NEWDIR:
	cmp	byte ptr Path[DI], '\'
	je	END_WHILE1_NEWDIR
	dec	DI
	jmp	DO_WHILE1_NEWDIR
END_WHILE1_NEWDIR:
	jmp	END_IF1_NEWDIR
ELSE_IF1_NEWDIR:
	RTRIM	Dir[SI+1], Dir[SI+1]
	MINDEX	SI, Dount, LenDir
	DELETE	Dir[SI+1], 1, 1	; убрать '\'
	MINDEX	SI, Dount, LenDir
	CONCAT	Path, Path, Dir[SI+1]	; Path=Path+F.Name
	LEN	Path
	mov	DI, AX
	mov	byte ptr Path[DI], '\'	; + '\'
END_IF1_NEWDIR:
	mov	byte ptr Path[DI+1], 0	; + 0
	mov	DoneFile, FALSE	; повторить поиск файлов
	ret
_NEWDIR	ENDP
;────────────────────────────────────────────────────────────────────;
_CIPHER	PROC	NEAR
	SETCOLOR	CIPHCOLOR
	call DirWriteXY
	call _FileName
	OPENF	Fi, NameFile, 2	; 2-чтение/запись
	cmp	ERROR, 0
	je	THEN_IFer_CIPHER
	jmp	ELSE_IFer_CIPHER
THEN_IFer_CIPHER:
DO_WHILEneof_CIPHER:	; while not eof(Fi)
	RECNOF	Fi, Nz
	READF	Fi, Fb, MaxBuffer, result
	cmp	result, 0	; (eof = 0)
	jne	BEGIN_WHILEneof_CIPHER
	jmp	END_WHILEneof_CIPHER
BEGIN_WHILEneof_CIPHER:
	MOVEMEM	Fb, dFb, result	; dFb[BX]=Fb[BX]
	cmp	result, MaxBuffer	; if result=MaxBuffer
	je	THEN_IF1_CIPHER
	jmp	ELSE_IF1_CIPHER
THEN_IF1_CIPHER:
	mov	iw, 0
	cmp	Ciphe, TRUE	; if Ciphe
	je	THEN_IF2_CIPHER
	jmp	ELSE_IF2_CIPHER
THEN_IF2_CIPHER:
DO_WHILE2_CIPHER:	; while iw <> MaxBuffer
	cmp	iw, MaxBuffer
	jne	BEGIN_WHILE2_CIPHER
	jmp	END_WHILE2_CIPHER
BEGIN_WHILE2_CIPHER:
	MINDEX	BX, iw, 2	; Fb[i]:=dFb[CYPHERKEY[i]]
	mov	DI, CIPHERKEY[BX]
	mov	SI, iw
	mov	AL, dFb[DI]
	mov	Fb[SI], AL
	inc	iw
	jmp	DO_WHILE2_CIPHER
END_WHILE2_CIPHER:
	jmp	END_IF2_CIPHER
ELSE_IF2_CIPHER:
DO_WHILE3_CIPHER:	; while iw <> MaxBuffer
	cmp	iw, MaxBuffer
	jne	BEGIN_WHILE3_CIPHER
	jmp	END_WHILE3_CIPHER
BEGIN_WHILE3_CIPHER:
	MINDEX	BX, iw, 2	; Fb[CYPHERKEY[i]]:=dFb[i]
	mov	DI, CIPHERKEY[BX]
	mov	SI, iw
	mov	AL, dFb[SI]
	mov	Fb[DI], AL
	inc	iw
	jmp	DO_WHILE3_CIPHER
END_WHILE3_CIPHER:
END_IF2_CIPHER:
	jmp	END_IF1_CIPHER
ELSE_IF1_CIPHER:
	mov	iw, 0
	mov	jw, 0
	cmp	Ciphe, TRUE	; if Ciphe
	je	THEN_IF3_CIPHER
	jmp	ELSE_IF3_CIPHER
THEN_IF3_CIPHER:
DO_WHILE4_CIPHER:	; while iw <> MaxBuffer
	cmp	iw, MaxBuffer
	jne	BEGIN_WHILE4_CIPHER
	jmp	END_WHILE4_CIPHER
BEGIN_WHILE4_CIPHER:
	mov	AX, iw	; if iw < result
	cmp	AX, result
	jb	THEN_IF4_CIPHER
	jmp	ELSE_IF4_CIPHER
THEN_IF4_CIPHER:
	MINDEX	BX, iw, 2	; if CIPHERKEY[iw] >= result
	mov	AX, CIPHERKEY[BX]
	cmp	AX, result
	jae	THEN_IF5_CIPHER
	jmp	ELSE_IF5_CIPHER
THEN_IF5_CIPHER:
	MINDEX	BX, jw, 2	; Multi[j]:=i
	mov	AX, iw
	mov	Multi[BX], AX
	inc	jw	; Inc(j)
	jmp	END_IF5_CIPHER
ELSE_IF5_CIPHER:
	MINDEX	BX, iw, 2	; Fb[i]:=dFb[CYPHERKEY[i]]
	mov	DI, CIPHERKEY[BX]
	mov	SI, iw
	mov	AL, dFb[DI]
	mov	Fb[SI], AL
END_IF5_CIPHER:
	jmp	END_IF4_CIPHER
ELSE_IF4_CIPHER:
	MINDEX	BX, iw, 2	; if CYPHERKEY[i] < result
	mov	AX, CIPHERKEY[BX]
	cmp	AX, result
	jb	THEN_IF6_CIPHER
	jmp	END_IF6_CIPHER
THEN_IF6_CIPHER:
	dec	jw	; dec j
	MINDEX	BX, iw, 2	; Fb[Multi[j]]:=dFb[CYPHERKEY[i]]
	mov	DI, CIPHERKEY[BX]
	MINDEX	BX, jw, 2
	mov	SI, Multi[BX]
	mov	AL, dFb[DI]
	mov	Fb[SI], AL
END_IF6_CIPHER:
END_IF4_CIPHER:
	inc	iw
	jmp	DO_WHILE4_CIPHER
END_WHILE4_CIPHER:
	jmp	END_IF3_CIPHER
ELSE_IF3_CIPHER:
DO_WHILE5_CIPHER:	; while iw <> MaxBuffer
	cmp	iw, MaxBuffer
	jne	BEGIN_WHILE5_CIPHER
	jmp	END_WHILE5_CIPHER
BEGIN_WHILE5_CIPHER:
	mov	AX, iw	; if iw < result
	cmp	AX, result
	jb	THEN_IF7_CIPHER
	jmp	ELSE_IF7_CIPHER
THEN_IF7_CIPHER:
	MINDEX	BX, iw, 2	; if CIPHERKEY[iw] >= result
	mov	AX, CIPHERKEY[BX]
	cmp	AX, result
	jae	THEN_IF8_CIPHER
	jmp	ELSE_IF8_CIPHER
THEN_IF8_CIPHER:
	MINDEX	BX, jw, 2	; Multi[j]:=i
	mov	AX, iw
	mov	Multi[BX], AX
	inc	jw	; Inc(j)
	jmp	END_IF8_CIPHER
ELSE_IF8_CIPHER:
	MINDEX	BX, iw, 2	; Fb[CYPHERKEY[i]]:=dFb[i]
	mov	DI, CIPHERKEY[BX]
	mov	SI, iw
	mov	AL, dFb[SI]
	mov	Fb[DI], AL
END_IF8_CIPHER:
	jmp	END_IF7_CIPHER
ELSE_IF7_CIPHER:
	MINDEX	BX, iw, 2	; if CYPHERKEY[i] < result
	mov	AX, CIPHERKEY[BX]
	cmp	AX, result
	jb	THEN_IF9_CIPHER
	jmp	END_IF9_CIPHER
THEN_IF9_CIPHER:
	dec	jw	; dec j
	MINDEX	BX, jw, 2	; Fb[CYPHERKEY[i]]:=dFb[Multi[j]]
	mov	SI, Multi[BX]
	MINDEX	BX, iw, 2
	mov	DI, CIPHERKEY[BX]
	mov	AL, dFb[SI]
	mov	Fb[DI], AL
END_IF9_CIPHER:
END_IF7_CIPHER:
	inc	iw
	jmp	DO_WHILE5_CIPHER
END_WHILE5_CIPHER:
END_IF3_CIPHER:
END_IF1_CIPHER:
	SEEKF	Fi, Nz
	WRITEF	Fi, Fb, result, result
	jmp	DO_WHILEneof_CIPHER
END_WHILEneof_CIPHER:
	CLOSEF	Fi
	jmp	END_IFer_CIPHER
ELSE_IFer_CIPHER:
	BOXDRAW BeginX-1,0,BeginX+48,2,BOX
	WRITESXY BeginX,1,MSGERRORCIPHER
	READKEY
	call RestTitle
END_IFer_CIPHER:
	ret
_CIPHER	ENDP
;────────────────────────────────────────────────────────────────────;
ALLCIPHER	PROC	NEAR
	cmp	Count, NOFILES
	jne	THEN_IF_ALLCIPHER
	jmp	END_IF_ALLCIPHER
THEN_IF_ALLCIPHER:
	SETCOLOR DIRCOLOR
	SCROLLUP 0,BeginX,BeginY,EndX,EndY
	push	Dount
	push	word ptr PozY
	mov	Dount, 0
	mov	PozY, BeginY
	call	RestTitle
DO_WHILE_ALLCIPHER:
	mov	AX, Count
	cmp	Dount, AX	; do while Dount<=Count
	jbe	BEGIN_WHILE_ALLCIPHER
	jmp	END_WHILE_ALLCIPHER
BEGIN_WHILE_ALLCIPHER:
	MINDEX	SI,Dount,LenDir
	cmp	byte ptr Dir[SI],Directory
	je	END_IF1_ALLCIPHER
	call	_CIPHER
END_IF1_ALLCIPHER:
	SETCOLOR DIRCOLOR
	call	DirWriteXY
	cmp	PozY, EndY
	je	ELSE_IF2_ALLCIPHER
	inc	PozY
	jmp short END_IF2_ALLCIPHER
ELSE_IF2_ALLCIPHER:
	SCROLLUP 1,BeginX,BeginY,EndX,EndY
END_IF2_ALLCIPHER:
	inc	Dount
	jmp	DO_WHILE_ALLCIPHER
END_WHILE_ALLCIPHER:
	pop	word ptr PozY
	pop	Dount
	call	RestTitle	
END_IF_ALLCIPHER:
	ret
ALLCIPHER	ENDP
;────────────────────────────────────────────────────────────────────;
WRITECIPHER PROC	NEAR
	SETCOLOR	CIPHCOLOR
	cmp	CIPHE, TRUE
	jne	ELSE_IF_WRITECIPHER
	WRITESXY BeginX+32, 22, MSGCIPHER_ON
	jmp	short END_IF_WRITECIPHER
ELSE_IF_WRITECIPHER:
	WRITESXY BeginX+32, 22, MSGCIPHER_DE
END_IF_WRITECIPHER:
	ret
WRITECIPHER ENDP
;────────────────────────────────────────────────────────────────────;
REGIMCIPHER PROC	NEAR
	cmp	CIPHE, TRUE
	jne	ELSE_IF_REGIMCIPHER
	mov	CIPHE, FALSE
	jmp	short END_IF_REGIMCIPHER
ELSE_IF_REGIMCIPHER:
	mov	CIPHE, TRUE
END_IF_REGIMCIPHER:
	call WRITECIPHER
	ret
REGIMCIPHER ENDP
;────────────────────────────────────────────────────────────────────;
VIEWFILE	PROC	NEAR
	cmp	Count, NOFILES	; if Count <> NOFILES and F.Attr = Directory
	jne	THEN1_IF1_VIEWFILE
	jmp	END_IF1_VIEWFILE
THEN1_IF1_VIEWFILE:
	MINDEX	SI, Dount, LenDir	; Загрузить структуру Dir
	cmp	byte ptr Dir[SI], Directory
	jne	THEN2_IF1_VIEWFILE
	jmp	END_IF1_VIEWFILE
THEN2_IF1_VIEWFILE:
	SETCOLOR	VIEWCOLOR
	BOXDRAW BeginX-1,0,BeginX+48,24,BOX
	SETCOLOR	MENUCOLOR
	SCROLLUP 0,BeginX,0,BeginX+47,0
	WRITESXY	BeginX+1,0,MSGNAMEFILE
	MINDEX	SI, Dount, LenDir
	WRITES	Dir[SI+1]
	WRITESXY BeginX+38,0,MSGESCQUIT
	SETCOLOR	VIEWCOLOR
	mov	iib, BeginX
	mov	jjb, 1
	call _FileName
	OPENF	Fi, NameFile, 0	; 0-только чтение
DO_WHILEneof_VIEWFILE:	; while not eof(Fi)
	READF	Fi, Fb, MaxBuffer, result
	cmp	result, 0	; (eof = 0)
	jne	BEGIN_WHILEneof_VIEWFILE
	jmp	END_WHILEneof_VIEWFILE
BEGIN_WHILEneof_VIEWFILE:
	sub	SI, SI
DO_WHILE_VIEWFILE:
	cmp	SI, result
	jne	BEGIN_WHILE_VIEWFILE
	jmp	END_WHILE_VIEWFILE
BEGIN_WHILE_VIEWFILE:
	mov	AL, Fb[SI]
	cmp	AL, 13
	je	THEN_IF4_VIEWFILE
	jmp	END_IF4_VIEWFILE
THEN_IF4_VIEWFILE:
	mov	iib, BeginX
	jmp	END_IF2_VIEWFILE
END_IF4_VIEWFILE:
	cmp	AL, 10
	je	THEN_IF5_VIEWFILE
	jmp	END_IF5_VIEWFILE
THEN_IF5_VIEWFILE:
	cmp	jjb, 23
	jne	THEN_IF6_VIEWFILE
	jmp	ELSE_IF6_VIEWFILE
THEN_IF6_VIEWFILE:
	inc	jjb
	jmp	END_IF6_VIEWFILE
ELSE_IF6_VIEWFILE:
	SCROLLUP 1,BeginX,1,BeginX+47,23
END_IF6_VIEWFILE:
	jmp	END_IF2_VIEWFILE
END_IF5_VIEWFILE:
	GOTOXY	iib, jjb
	WRITEC	Fb[SI], 1
	cmp	iib, BeginX+47
	jne	THEN_IF2_VIEWFILE
	jmp	ELSE_IF2_VIEWFILE
THEN_IF2_VIEWFILE:
	inc	iib
	jmp	END_IF2_VIEWFILE
ELSE_IF2_VIEWFILE:
	cmp	jjb, 23
	jne	THEN_IF3_VIEWFILE
	jmp	ELSE_IF3_VIEWFILE
THEN_IF3_VIEWFILE:
	mov	iib, BeginX
	inc	jjb
	jmp	END_IF3_VIEWFILE
ELSE_IF3_VIEWFILE:
	mov	iib, BeginX
	SCROLLUP 1,BeginX,1,BeginX+47,23
END_IF3_VIEWFILE:
END_IF2_VIEWFILE:
	mov	AH, 01h	; PRESKEY
	int	16h
	je	END_IF7_VIEWFILE
	READKEY
	cmp	AL, ESCKEY
	jne	END_IF8_VIEWFILE
	jmp	END_IF9_VIEWFILE
END_IF8_VIEWFILE:
END_IF7_VIEWFILE:
	inc	SI
	jmp	DO_WHILE_VIEWFILE
END_WHILE_VIEWFILE:
	jmp	DO_WHILEneof_VIEWFILE
END_WHILEneof_VIEWFILE:
	READKEY
END_IF9_VIEWFILE:
	CLOSEF	Fi
	call RestTitle
END_IF1_VIEWFILE:
	ret
VIEWFILE	ENDP
;────────────────────────────────────────────────────────────────────;
WRITESORT	PROC	NEAR
	SETCOLOR	TITLCOLOR
	cmp	FideDir, TRUE	; if FideDir=TRUE
	jne	ELSE_IF_WRITESORT
	WRITESXY BeginX+41,16,MSGSORT_ON
	jmp	END_IF_WRITESORT
ELSE_IF_WRITESORT:
	WRITESXY BeginX+41,16,MSGSORT_OFF
END_IF_WRITESORT:
	ret
WRITESORT	ENDP
;────────────────────────────────────────────────────────────────────;
REGIMSORT PROC	NEAR
	cmp	FideDir, TRUE	; Меняет режим сортировки
	jne	ELSE_IF_REGIMSORT
	mov	FideDir, FALSE
	jmp	END_IF_REGIMSORT
ELSE_IF_REGIMSORT:
	mov	FideDir, TRUE
END_IF_REGIMSORT:
	call WRITESORT
	mov	DoneFile, FALSE	; повторить поиск файлов
	ret
REGIMSORT ENDP
;────────────────────────────────────────────────────────────────────;
DRIVEDISK PROC	NEAR
	SETCOLOR	QUESCOLOR
	BOXDRAW BeginX-1,0,BeginX+48,2,BOX
	PICTURET	BeginX,1, TitleDisk
	SETCOLOR	INPUTCOLOR
	SETCURSOR UpCursor	; Поставить курсор
REPEAT1_DRIVEDISK:
	GOTOXY	BeginX+23, 1
	WRITEC	Path, 1
REPEAT2_DRIVEDISK:
	READKEY
	cmp	AL, ESCKEY
	jne	THEN_IF1_DRIVEDISK
	jmp	QUIT_DRIVEDISK
THEN_IF1_DRIVEDISK:
	cmp	AL, NULLKEY
	jne	THEN_IF2_DRIVEDISK
	jmp	REPEAT2_DRIVEDISK
THEN_IF2_DRIVEDISK:
	and	AL,11011111b
	cmp	AL, 'A'	; if Char >= 'A' and Char <= 'F'
	jae	THEN_IF3_DRIVEDISK
	jmp	REPEAT2_DRIVEDISK
THEN_IF3_DRIVEDISK:
	cmp	AL, 'Z'
	jbe	THEN_IF4_DRIVEDISK
	jmp	REPEAT2_DRIVEDISK
THEN_IF4_DRIVEDISK:
	mov	NameFile, AL
	GOTOXY	BeginX+23, 1
	WRITEC	NameFile, 1
	mov	NameFile+1, ':'
	mov	NameFile+2, '\'
	mov	NameFile+3, 0
	CONCAT	NameFile,NameFile,Mould
	FINDFIRST	NameFile, 16h
	cmp	ERROR, 0
	je	UNTIL1_DRIVEDISK
	cmp	ERROR, 12h
	je	UNTIL1_DRIVEDISK
	jmp	REPEAT1_DRIVEDISK
UNTIL1_DRIVEDISK:
	mov	AL, NameFile
	mov	Path, AL
	mov	Path+1, ':'
	mov	Path+2, '\'
	mov	Path+3, 0
	mov	DoneFile, FALSE
QUIT_DRIVEDISK:
	SETCURSOR NoCursor	; Убрать курсор
	call RestTitle
	ret
DRIVEDISK ENDP
;────────────────────────────────────────────────────────────────────;
INPMOULD	PROC	NEAR
	SETCOLOR	QUESCOLOR
	BOXDRAW BeginX-1,0,BeginX+48,2,BOX
	PICTURET	BeginX,1, TitleMould
	SETCOLOR	INPUTCOLOR
REPEAT_INPMOULD:
	GIVES	dMould, Mould
	FILLCHAR	' ', dMould, 12
	SETCURSOR UpCursor	; Поставить курсор
	READSXY	BeginX+23, 1, dMould
	SETCURSOR NoCursor	; Убрать курсор
	cmp	EditKey1, ESCKEY
	jne	THEN_IF_INPMOULD
	jmp	QUIT_INPMOULD
THEN_IF_INPMOULD:
	GIVES	NameFile, Path
	LRTRIM	dMould, dMould
	CONCAT	NameFile,NameFile,dMould
	FINDFIRST	NameFile, 16h
	cmp	ERROR, 0
	je	UNTIL_INPMOULD
	cmp	ERROR, 12h
	je	UNTIL_INPMOULD
	jmp	REPEAT_INPMOULD
UNTIL_INPMOULD:
	GIVES	Mould, dMould
	mov	DoneFile, FALSE
QUIT_INPMOULD:
	call RestTitle
	ret
INPMOULD	ENDP
;────────────────────────────────────────────────────────────────────;
NASTROIKA PROC	NEAR
	SETCOLOR	QUESCOLOR
	BOXDRAW	EndX+1,BeginY-1,BeginX+48,EndY+1,BOX
	PATHEXEC	NameFile
	OPENF	Fi, NameFile, 02h	; Чтение/Запись
	cmp	ERROR, 0
	je	THEN_IF1_NASTROIKA
	jmp	ELSE_IF1_NASTROIKA
THEN_IF1_NASTROIKA:
	lea	AX, Parole0
	sub	AX, 256
	mov	word ptr Nz, AX
	mov	word ptr Nz+2, 0
	SEEKF	Fi, Nz
	READF	FI, iib, 1, result
	mov	AL, iib
	cmp	AL, Parole0
	je	THEN1_IF2_NASTROIKA
	jmp	ELSE_IF2_NASTROIKA
THEN1_IF2_NASTROIKA:
	lea	AX, Parole1
	sub	AX, 256
	mov	word ptr Nz, AX
	mov	word ptr Nz+2, 0
	SEEKF	Fi, Nz
	READF	FI, iib, 1, result
	mov	AL, iib
	cmp	AL, Parole1
	je	THEN2_IF2_NASTROIKA
	jmp	ELSE_IF2_NASTROIKA
THEN2_IF2_NASTROIKA:
	lea	AX, Parole2
	sub	AX, 256
	mov	word ptr Nz, AX
	mov	word ptr Nz+2, 0
	SEEKF	Fi, Nz
	READF	FI, iib, 1, result
	mov	AL, iib
	cmp	AL, Parole2
	je	THEN3_IF2_NASTROIKA
	jmp	ELSE_IF2_NASTROIKA
THEN3_IF2_NASTROIKA:
	lea	AX, Parole3
	sub	AX, 256
	mov	word ptr Nz, AX
	mov	word ptr Nz+2, 0
	SEEKF	Fi, Nz
	READF	FI, iib, 1, result
	mov	AL, iib
	cmp	AL, Parole3
	je	THEN4_IF2_NASTROIKA
	jmp	ELSE_IF2_NASTROIKA
THEN4_IF2_NASTROIKA:
	call Install
	jmp	END_IF2_NASTROIKA
ELSE_IF2_NASTROIKA:
	SETCOLOR	ERRORCOLOR
	WRITESXY EndX+6, BeginY+8, MSGERROR2
	WRITES	ProgName
	WRITES	MSGTREET
	READKEY
END_IF2_NASTROIKA:
	CLOSEF Fi
	jmp	END_IF1_NASTROIKA
ELSE_IF1_NASTROIKA:
	SETCOLOR	ERRORCOLOR
	WRITESXY EndX+6, BeginY+8, MSGERROR1
	WRITES	ProgName
	WRITES	MSGTREET
	READKEY
END_IF1_NASTROIKA:
	call RestTitle
	ret
NASTROIKA ENDP
;────────────────────────────────────────────────────────────────────;
_FILENAME PROC	NEAR
	MINDEX	SI, Dount, LenDir
	CONCAT	NameFile,Path,Dir[SI+1]	; индекс на F.Name
	RTRIM	NameFile, NameFile
	ret
_FILENAME ENDP
;────────────────────────────────────────────────────────────────────;
_PICTURET PROC	NEAR
	push ES
	mov	AX, SegmScrn	; загрузить адрес экрана
	mov	ES, AX	; Seg Screen
	sub	AX, AX	; Off=(Y*(MaxTextX+1)+X)*2
	mov	AL, BH	; Y
	sub	CX, CX
	mov	CL, MaxTextX
	inc	CX
	mul	CX
	sub	CX, CX
	mov	CL, BL	; X
	add	AX, CX
	shl	AX, 1	; *2
	mov	DI, AX
	sub	BX, BX
DO_WHILE_PICTURET:	; while Char <> 255
	mov	AL, [SI]
	cmp	AL, 255
	jne	BEGIN_WHILE_PICTURET
	jmp	END_WHILE_PICTURET
BEGIN_WHILE_PICTURET:
	cmp	AL, 254
	jne	ELSE_IF1_PICTURET
	inc	SI
	SETCOLOR	[SI]
	jmp	END_IF1_PICTURET
ELSE_IF1_PICTURET:
	cmp	AL, 0
	jne	ELSE_IF2_PICTURET
	sub	BX, BX
	sub	AX, AX	; DI+(MaxTextX+1)*2
	mov	AL, MaxTextX
	inc	AX
	shl	AX, 1	; *2
	add	DI, AX
	jmp	END_IF2_PICTURET
ELSE_IF2_PICTURET:
	mov	AH, TextAttr
	mov	ES:[DI+BX], AX
	inc	BX
	inc	BX
END_IF2_PICTURET:
END_IF1_PICTURET:
	inc	SI
	jmp	DO_WHILE_PICTURET
END_WHILE_PICTURET:
	pop	ES
	ret
_PICTURET ENDP
;────────────────────────────────────────────────────────────────────;
Install	PROC NEAR
	SETCOLOR	LABLCOLOR
	WRITESXY	EndX+10,BeginY,MSGINSTALL
	SETCOLOR	QUESCOLOR
	PICTURET	EndX+3,BeginY+2,TitleInstl
	mov	DoneInst, TRUE
DO_WHILE_Install:	; do while
	READKEY
	cmp	AL, NULLKEY	; if
	jne	ELSE_IF_Install
	cmp	AH, F1KEY	; do case
	jne	M1_CASE_Install
	call WriteParole
	jmp	END_CASE_Install
M1_CASE_Install:
	cmp	AH, F2KEY
	jne	END_CASE_Install
	call WriteKey
END_CASE_Install:
	jmp	END_IF_Install
ELSE_IF_Install:
	cmp	AL, ESCKEY
	jne	END_IF_Install
	mov	DoneInst, FALSE
END_IF_Install:
	cmp	DoneInst, TRUE
	je	DO_WHILE_Install
	ret
Install	ENDP
;────────────────────────────────────────────────────────────────────;
ReadParole PROC NEAR
	sub	SI, SI
DO_WHILE_ReadParole:
	cmp	SI, 4
	je	END_WHILE_ReadParole
	READKEY
	cmp	AL, NULLKEY
	je	END_IF1_ReadParole
	mov	Parole[SI], AL
	inc	SI
END_IF1_ReadParole:
	jmp	DO_WHILE_ReadParole
END_WHILE_ReadParole:
	mov	AL, FALSE
	mov	AH, Parole+0
	cmp	AH, Parole0
	jne	END_IF2_ReadParole
	mov	AH, Parole+1
	cmp	AH, Parole1
	jne	END_IF2_ReadParole
	mov	AH, Parole+2
	cmp	AH, Parole2
	jne	END_IF2_ReadParole
	mov	AH, Parole+3
	cmp	AH, Parole3
	jne	END_IF2_ReadParole
	mov	AL, TRUE
END_IF2_ReadParole:
	ret
ReadParole ENDP
;────────────────────────────────────────────────────────────────────;
WriteParole PROC NEAR
	SETCOLOR	CIPHCOLOR
	WRITESXY	EndX+5,BeginY+10,MSGESCBREAK
	WRITESXY	EndX+5,BeginY+8,MSGWPAR
	SETCOLOR	INPUTCOLOR
	SETCURSOR UpCursor
	READS	Parole
	SETCURSOR NoCursor
	cmp	EditKey1, ESCKEY
	jne	THEN_IF_WriteParole
	jmp	END_IF_WriteParole
THEN_IF_WriteParole:
	lea	AX, Parole0
	sub	AX, 256
	mov	word ptr Nz, AX
	mov	word ptr Nz+2, 0
	SEEKF	Fi, Nz
	WRITEF	Fi, Parole+0, 1, result
	mov	AL, Parole+0
	mov	Parole0, AL
	lea	AX, Parole1
	sub	AX, 256
	mov	word ptr Nz, AX
	mov	word ptr Nz+2, 0
	SEEKF	Fi, Nz
	WRITEF	Fi, Parole+1, 1, result
	mov	AL, Parole+1
	mov	Parole1, AL
	lea	AX, Parole2
	sub	AX, 256
	mov	word ptr Nz, AX
	mov	word ptr Nz+2, 0
	SEEKF	Fi, Nz
	WRITEF	Fi, Parole+2, 1, result
	mov	AL, Parole+2
	mov	Parole2, AL
	lea	AX, Parole3
	sub	AX, 256
	mov	word ptr Nz, AX
	mov	word ptr Nz+2, 0
	SEEKF	Fi, Nz
	WRITEF	Fi, Parole+3, 1, result
	mov	AL, Parole+3
	mov	Parole3, AL
END_IF_WriteParole:
	SETCOLOR	QUESCOLOR
	SCROLLUP 0,EndX+3,BeginY+5,EndX+35,EndY
	ret
WriteParole ENDP
;────────────────────────────────────────────────────────────────────;
WriteKey	PROC	NEAR
	SETCOLOR	CIPHCOLOR
	WRITESXY	EndX+5,BeginY+8,MSGTUSOV
	WRITESXY	EndX+5,BeginY+10,MSGESCBREAK
	READKEY
	cmp	AL, ESCKEY
	jne	THEN_IF1_WriteKey
	jmp	END_IF1_WriteKey
THEN_IF1_WriteKey:
	SETCOLOR	QUESCOLOR
	SCROLLUP 0,EndX+3,BeginY+5,EndX+35,EndY
	SETCOLOR	CIPHCOLOR
	WRITESXY	EndX+5,BeginY+8,MSGTUSING
	WRITESXY	EndX+5,BeginY+10,MSGSTOP
	sub	CX, CX
DO_WHILE1_WriteKey:	; while
	MINDEX	SI, CX, 2
	mov	Multi[SI], CX
	inc	CX
	cmp	CX, MaxBuffer
	jne	DO_WHILE1_WriteKey
	RANDOMIZE
DO_WHILE2_WriteKey:	; while
	RANDOM	MaxBuffer, iw
	RANDOM	MaxBuffer, jw
	MINDEX	SI, iw, 2
	MINDEX	DI, jw, 2
	mov	AX, Multi[SI]
	mov	DX, Multi[DI]
	mov	Multi[SI], DX
	mov	Multi[DI], AX
	PRESKEY
	cmp	AL, TRUE
	jne	DO_WHILE2_WriteKey
	READKEY
	SETCOLOR	QUESCOLOR
	SCROLLUP 0,EndX+3,BeginY+5,EndX+35,EndY
	SETCOLOR	CIPHCOLOR
	WRITESXY	EndX+5,BeginY+8,MSGSAVET
	WRITESXY	EndX+5,BeginY+10,MSGESCBREAK
	READKEY
	cmp	AL, ESCKEY
	jne	THEN_IF2_WriteKey
	jmp	END_IF2_WriteKey
THEN_IF2_WriteKey:
	SETCOLOR	QUESCOLOR
	SCROLLUP 0,EndX+3,BeginY+5,EndX+35,EndY
	SETCOLOR	CIPHCOLOR
	WRITESXY	EndX+5,BeginY+8,MSGSAVING
	sub	CX, CX
DO_WHILE3_WriteKey:	; while
	MINDEX	SI, CX, 2
	mov	AX, Multi[SI]
	mov	CIPHERKEY[SI], AX
	inc	CX
	cmp	CX, MaxBuffer
	jne	DO_WHILE3_WriteKey
	lea	AX, CIPHERKEY
	sub	AX, 256
	mov	word ptr Nz, AX
	mov	word ptr Nz+2, 0
	SEEKF	Fi, Nz
	mov	AX, MaxBuffer
	shl	AX, 1	; MaxBuffer * 2
	mov	result, AX
	WRITEF	Fi, CIPHERKEY, result, result
END_IF2_WriteKey:
END_IF1_WriteKey:
	SETCOLOR	QUESCOLOR
	SCROLLUP 0,EndX+3,BeginY+5,EndX+35,EndY
	ret
WriteKey	ENDP
;────────────────────────────────────────────────────────────────────;
;	Начало программы загpузки	;
;────────────────────────────────────────────────────────────────────;
START:	; Старт
	mov	BL,DS:[5Dh]	; FCB1[1]
	and	BL,11011111b	; Преобразовать ключ в заглавную букву
	cmp	BL, 'M'		; if не оставлять программу резидентом
	je	END_IF1_MAIN
	call _RUNDIR
	int	20h
END_IF1_MAIN:	; endif
	mov	AX, 3509h	; прочитаем адрес INT 09
	int	21h
	mov	AX, ES:[bx-2]	; проверим присутствие
	cmp	AX, CS:presence	; программа в памяти
	je	already	; уже загружено, выход
	mov	CS:old9o, BX	; модифицируем код
	mov	CS:old9s, ES
	mov	AX, 3521h	; прочитаем адрес INT 21
	int	21h
	mov	CS:old21o, BX
	mov	CS:old21s, ES
	cli	; критический участок
	lea	DX, _INT09	; адрес подпрограммы
	mov	AX, 2509h	; функция установки вектора
	int	21h	; установим вектор INT 09
	lea	DX, _INT21	; установим вектор INT 21
	mov	AX, 2521h
	int	21h
	sti	; конец критического участка
	mov	AH, 09h	; Сообщение о загрузке
	lea	DX, MSG_LOAD	; программы
	int	21h
	lea	DX, MASMLIB_END	; Занесение адpеса конца пpогpаммы
	add	DX, Off_END	; + буфер
	int	27h	; Завершить и остаться резидентным
already:
	push CS	; подготовим сегменты
	pop	DS
	lea	DX, LOADED	; адрес сообщения об ошибке
	mov	AX, 0900h	; функция вывода строки
	int	21h	; выведем сообщение об ошибке
	int	20h	; и завершим работу
;────────────────────────────────────────────────────────────────────;
;	Переменные программы загрузки	;
;────────────────────────────────────────────────────────────────────;
LOADED	db 10,13,'CIPHER уже загружен!',10,13,10,13
	db 'Вызов <Alt>+<LeftShift>',10,13,10,13,'$'
MSG_LOAD	db 10,13,'Резидентный CIPHER активен.',10,13,'$'
	db 'cipher/m - оставить резидентом.'
	db 'Размер НЕЗАРАЖЕННОГО файла - 22245 байт.'
;────────────────────────────────────────────────────────────────────;
;	Конец программы	;
;────────────────────────────────────────────────────────────────────;
CODE    ENDS
        END     BEGIN
