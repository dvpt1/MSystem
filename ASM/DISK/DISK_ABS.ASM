;────────────────────────────────────────────────────────────────────;
;───────────── Microsoft (R) Macro Assembler  Version 4.0 ───────────;
;────────────────────────────────────────────────────────────────────;
;
;title DISKPROB.ASM
;
IF1
INCLUDE C:\MASM\LIB\MACROLIB.INC
INCLUDE C:\MASM\LIB\MACROUT.INC
ENDIF
INCLUDE C:\MASM\LIB\EXTRNLIB.INC
INCLUDE C:\MASM\LIB\EXTRNUT.INC
INCLUDE C:\MASM\LIB\CONSTLIB.INC
;
CODE SEGMENT
     org 100h
     ASSUME CS:CODE, DS:CODE
     jmp BEGIN            ; Переход на начало программы
     s1 db ' Максимальный номер головки DH = ',0
     n1_max db 1
     s2 db ' Количество имеющихся жестких дисков DL = ',0
     n2_max db 2
     s3 db ' Наибольший номер цилиндра CH = ',0
     n3_max db 39
     s4 db ' Наибольший номер сектора CL = ',0
     n4_max db 9
     s_err1 db ' ERROR чтения параметров диковода AH = ',0
     s_err2 db ' ERROR сжатия памяти AX = ',0
     s_err3 db ' ERROR выделения памяти AX = ',0
     s_err4 db ' ERROR чтения данных дисковода AH = ',0
     s_err5 db ' ERROR записи данных дисковода AH = ',0
     n1_tek db 0          ; текущий номер головки
     n3_tek db 0          ; текущий номер цилиндра
     n4_tek db 1          ; текущий номер сектора
     msgread   db ' Читаю... ',0
     msgwrite  db ' Пишу...  ',0
     msgn1_tek db ' Головка - ',0
     msgn3_tek db ' Цилиндр - ',0
BEGIN:
     INITDISPLAY
     SETCOLOR 00001111b
     CLRSCR
;     mov  AH, 08h       ; чтение параметров дисковода
;     mov  DL, 00h       ; адрес дисковода A
;     int  13h
;     jnb  NERR1
;     jmp  ERR1
;NERR1:
     SETCOLOR 00101111b
;     mov  n1_max, DH
;     mov  n2_max, DL
;     mov  n3_max, CH
;     mov  n4_max, CL
     WRITESXY 1, 3, s1
     WRITEB n1_max
     WRITESXY 1, 4, s2
     WRITEB n2_max
     WRITESXY 1, 5, s3
     WRITEB n3_max
     WRITESXY 1, 6, s4
     WRITEB n4_max
     push CS
     pop  ES
     mov  AH, 4Ah       ; подготовить память для распределения (сжать)
     mov  BX, 500
     int  21h
     jnb  NERR2
     jmp  ERR2
NERR2:
     mov  AH, 48h       ; выделить память
     mov  BX, 4000      ; 64000 = 4000 * 16
     int  21h
     jnb  NERR3
     jmp  ERR3
NERR3:
     mov  ES, AX        ; теперь ES указывает на буфер
     mov  n1_tek, 0
     mov  n3_tek, 0
     mov  n4_tek, 1
     mov  AH, 00h         ; сброс дисковода
     mov  DL, 00h         ; адрес дисковода A
     int  13h
     mov  AH, 00h         ; сброс дисковода
     mov  DL, 01h         ; адрес дисковода B
     int  13h
WHILE1:
     WRITESXY 1, 8, msgread
     WRITESXY 1, 9, msgn1_tek
     WRITEB n1_tek
     WRITESXY 1,10, msgn3_tek
     WRITEB n3_tek
     mov  AH, 02h         ; чтение дисковода
     mov  DL, 00h         ; адрес дисковода A
     mov  DH, n1_tek      ; адрес головки
     mov  CH, n3_tek      ; адрес цилиндра
     mov  CL, n4_tek      ; адрес сектора
     mov  AL, n4_max      ; количество секторов
     mov  BX, 00h         ; ES:BX - буфер
     int  13h
     jnb  NERR4
     jmp  ERR4
NERR4:
     WRITESXY 1, 8, msgwrite
     mov  AH, 03h         ; запись дисковода
     mov  DL, 01h         ; адрес дисковода B
     mov  DH, n1_tek      ; адрес головки
     mov  CH, n3_tek      ; адрес цилиндра
     mov  CL, n4_tek      ; адрес сектора
     mov  AL, n4_max      ; количество секторов
     mov  BX, 00h         ; ES:BX - буфер
     int  13h
     jnb  NERR5
     jmp  ERR5
NERR5:
     mov  AL, n3_tek
     cmp  AL, n3_max
     je   END_IF1
     inc  n3_tek
     jmp  WHILE1
END_IF1:
     mov  AL, n1_tek
     cmp  AL, n1_max
     je   END_IF2
     inc  n1_tek
     mov  n3_tek, 0
     jmp  WHILE1
END_IF2:
QUIT:
     int  20h
;ERR1:
;     SETCOLOR 11001111b
;     mov  byte ptr ERROR, AH
;     WRITESXY 1,12, s_err1
;     WRITEB ERROR
;     jmp  QUIT
ERR2:
     SETCOLOR 11001111b
     mov  ERROR, AX
     WRITESXY 1,12, s_err2
     WRITEW ERROR
     jmp  QUIT
ERR3:
     SETCOLOR 11001111b
     mov  ERROR, AX
     WRITESXY 1,12, s_err3
     WRITEW ERROR
     jmp  QUIT
ERR4:
     SETCOLOR 11001111b
     mov  byte ptr ERROR, AH
     WRITESXY 1,12, s_err4
     WRITEB ERROR
     jmp  QUIT
ERR5:
     SETCOLOR 11001111b
     mov  byte ptr ERROR, AH
     WRITESXY 1,12, s_err5
     WRITEB ERROR
     jmp  QUIT
;
CODE ENDS
     END
