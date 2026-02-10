;────────────────────────────────────────────────────────────────────;
;───────────── Microsoft (R) Macro Assembler  Version 4.0 ───────────;
;────────────────────────────────────────────────────────────────────;
;
;title DISK_VAR.ASM
;
include d:\tasm\lib\asmlib.mac
include d:\tasm\lib\asmlib.ext
include d:\tasm\lib\constlib.equ
include mstruc.mac
include mmacros.mac
include mbios.mac
include mdos.mac
;
CODE SEGMENT
     org 100h
     ASSUME CS:CODE, DS:CODE
START:	jmp BEGIN            ; Переход на начало программы
     bufferw label word
     bufferb  db 1024 dup(?)
     s1  db '+0bH 2 │SectSiz│  байт на сектор - ',0
     s2  db '+0dH 1 │ClustSiz  секторов на единицу распределения (кластер) - ',0
     s3  db '+0eH 2 │ResSecs│  резервных секторов (секторов перед первой FAT) - ',0
     s4  db '+10H 1 │FatCnt    число таблиц FAT - ',0
     s5  db '+11H 2 │RootSiz│  макс.число 32-байтовых элементов корневого оглавления - ',0
     s6  db '+13H 2 │TotSecs│  общее число секторов на носителе (раздел DOS) - ',0
     s7  db '+15H 1 │Media     дескриптор носителя (то же, что 1-й байт FAT) - ',0
     s8  db '+16H 2 │FatSize│  число секторов в одной FAT - ',0
     s9  db '+18H 2 │TrkSecs│  секторов на дорожку (цилиндр) - ',0
     s10 db '+1aH 2 │HeadCnt│  число головок чтения/записи (поверхностей) - ',0
     s11 db '+1bH 2 │HidnSec│  спрятанных секторов (исп. в схемах разделения) - ',0
msgdisk db 'Drive - ',0
disk db 0
BEGIN:
     INITDISPLAY
     SETCOLOR 00001111b
     CLRSCR
     SETCOLOR 01110000b
     WRITESXY 1,1,@ msgdisk
     READB @ disk
     ABSREAD disk,1,0,@ bufferb
NERR4:
     WRITESXY 1, 1,@ s1
     WRITEW  bufferw[0Bh]
     WRITESXY 1, 2,@ s2
     WRITEB  bufferb[0Dh]
     WRITESXY 1, 3,@ s3
     WRITEW  bufferw[0Eh]
     WRITESXY 1, 4,@ s4
     WRITEB  bufferb[10h]
     WRITESXY 1, 5,@ s5
     WRITEW  bufferw[11h]
     WRITESXY 1, 6,@ s6
     WRITEW  bufferw[13h]
     WRITESXY 1, 7,@ s7
     WRITEB  bufferb[15h]
     WRITESXY 1, 8,@ s8
     WRITEW  bufferw[16h]
     WRITESXY 1, 9,@ s9
     WRITEW  bufferw[18h]
     WRITESXY 1,10,@ s10
     WRITEW  bufferw[1Ah]
     WRITESXY 1,11,@ s11
     WRITEW  bufferw[1Bh]

     int  20h
;
CODE ENDS
     END	START
