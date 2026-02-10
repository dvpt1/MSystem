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
     BUFFER         db 512 dup(1)
     STATUS_BUFFER  db 7 dup(1)
     n1_tek db 0          ; текущий номер головки
     n2_tek db 0          ; текущий номер цилиндра
     n3_tek db 1          ; текущий номер сектора
     msgread   db ' Читаю... ',0
     msgwrite  db ' Пишу...  ',0
     msgn1_tek db ' Головка - ',0
     msgn2_tek db ' Цилиндр - ',0
     msgn3_tek db ' Сектор - ',0
     t1  db '+0 байт статуса 0 - ',0
     t2  db '+1 байт статуса 1 - ',0
     t3  db '+2 байт статуса 2 - ',0
     t4  db '+3 номер дорожки - ',0
     t5  db '+4 номер головки - ',0
     t6  db '+5 номер сектора - ',0
     t7  db '+6 код байтов на сектор - ',0
BEGIN:
     push CS
     pop  ES
     INITDISPLAY
     SETCOLOR 00001111b
     CLRSCR
     mov  n1_tek, 0
     mov  n2_tek, 0
     mov  n3_tek, 1
     mov  AH, 00h         ; сброс дисковода
     mov  DL, 00h         ; адрес дисковода A
     int  13h
     mov  AH, 00h         ; сброс дисковода
     mov  DL, 01h         ; адрес дисковода B
     int  13h
WHILE1:
     WRITESXY 20, 5, msgread
     WRITESXY 20, 6, msgn1_tek
     WRITEB n1_tek
     WRITESXY 20, 7, msgn2_tek
     WRITEB n2_tek
     WRITESXY 20, 8, msgn3_tek
     WRITEB n3_tek
     mov  DL, 00h         ; адрес дисковода A
     mov  DH, n1_tek      ; адрес головки
     mov  CH, n2_tek      ; адрес цилиндра
     mov  CL, n3_tek      ; адрес сектора
     call SECTOR_READ
     call STATUS_SCR
     WRITESXY 20, 5, msgwrite
     mov  DL, 01h         ; адрес дисковода B
     mov  DH, n1_tek      ; адрес головки
     mov  CH, n2_tek      ; адрес цилиндра
     mov  CL, n3_tek      ; адрес сектора
     call SECTOR_WRITE
     call STATUS_SCR
     cmp  n3_tek, 9
     je   END_IF1
     inc  n3_tek
     jmp  WHILE1
END_IF1:
     cmp  n2_tek, 39
     je   END_IF2
     inc  n2_tek
     mov  n3_tek, 1
     jmp  WHILE1
END_IF2:
     cmp  n1_tek, 1
     je   END_IF3
     inc  n1_tek
     mov  n2_tek, 0
     mov  n3_tek, 1
     jmp  WHILE1
END_IF3:
     int  20h
;
STATUS_SCR  PROC  NEAR
     WRITESXY 1,13, t1
     WRITEB  status_buffer[0]
     WRITESXY 1,14, t2
     WRITEB  status_buffer[1]
     WRITESXY 1,15, t3
     WRITEB  status_buffer[2]
     WRITESXY 1,16, t4
     WRITEB  status_buffer[3]
     WRITESXY 1,17, t5
     WRITEB  status_buffer[4]
     WRITESXY 1,18, t6
     WRITEB  status_buffer[5]
     WRITESXY 1,19, t7
     WRITEB  status_buffer[6]
     ret
STATUS_SCR  ENDP
;
INCLUDE DISKPORT.ASM
;
CODE ENDS
     END
