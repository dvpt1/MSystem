; INITCON.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mbios.mac

.CODE

;------ Переменные экрана
COMMON	<byte	ScrnAttr	00000111b>	; Выдаваемый аттрибут
COMMON	<byte	ScrnPage	0>	; Страница
COMMON	<byte	ScrnMode	3>	; Текущий режим экрана
COMMON	<word	ScrnSegm	0B800h>	; Адрес дисплея
COMMON	<label	WinMin		word>	; Миним.
COMMON	<byte	ScrnMinX	0>	; Минимальная колонка дисплея
COMMON	<byte	ScrnMinY	0>	; Минимальная строка дисплея
COMMON	<label	WinMax		word>	; Максим.
COMMON	<byte	ScrnMaxX	79>	; Максимальная колонка дисплея
COMMON	<byte	ScrnMaxY	24>	; Максимальная строка дисплея
COMMON	<byte	ScrnCurX	80>	; Количество колонок
COMMON	<byte	ScrnCurY	25>	; Количество строк

;------ Инициализирует дисплей
func	initcon,,,,public
	GetVideoMode	,<cs:ScrnMode,cs:ScrnCurX,cs:ScrnPage>
	dec	AH			; MaxX = AH - 1
	mov	cs:ScrnMaxX, AH
	mov	cs:ScrnMinX, 00h
	mov	cs:ScrnMinY, 00h
	ScreenRows	<24>,<cs:ScrnMaxY>
	inc	DL
	mov	cs:ScrnCurY, DL
	if$	<cs:ScrnMode ne 7>	; Проверка на MonoDisplay
		mov	AX, 0B900h-0B800h	; Длина смещения с учетом
		xor	DH, DH
		mov	DL, cs:ScrnPage
		mul	DX			; номера страницы
		mov	cs:ScrnSegm, 0B800h	; Адрес дисплея
		add	cs:ScrnSegm, AX		; с учетом номера страницы
	else$
		mov	cs:ScrnSegm, 0B000h	; Адрес дисплея
	endif$
endf

END
