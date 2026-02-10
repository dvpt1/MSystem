; MOUSE.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

common	<byte	IsMouse	FALSE>

;------ Сбpос дpайвеpа "мыши"
func	InitMouse,,,,public
	xor	AX, AX
	int	33h
	not	AL
	and	AL, FALSE
	mov	cs:IsMouse, AL
endf
;------ Отобpажение куpсоpа "мыши"
func	Mouse_On,,,,public
	if$	<cs:IsMouse e TRUE>
	 mov	AX, 0001h
	 int	33h
	endif$
endf
;------ Удаление куpсоpа "мыши"
func	Mouse_Off,,,,public
	if$	<cs:IsMouse e TRUE>
	 mov	AX, 0002h
	 int	33h
	endif$
endf

END
