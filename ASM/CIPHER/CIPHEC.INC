;───21.05.91──────────────────────────── Автор: Конюхов Д.Л.─────────;
;                                                                    ;
;                      Программа шифровальщик                        ;
;                           (константы)                              ;
;────────────────────────────────────────────────────────────────────;
;───────────── Microsoft (R) Macro Assembler  Version 4.0 ───────────;
;────────────────────────────────────────────────────────────────────;
;
;title CIPHEC.INC
;
CODE SEGMENT PUBLIC
  LenOldScr  equ 2500
  MaxBuffer  equ 2000
  MaxDirSize equ 512   ; Количество файлов в каталоге
  LenDir     equ 14    ; Длина структуры Dir
  LenBufDir  equ 7168  ; Буфер под Dir (MaxDirSize * LenDir)
  Off_END    equ LenBufDir+LenOldScr
  LenPath    equ 67
  Directory  equ 10h
  NOFILES    equ 65535
  BeginY     equ  3
  EndY       equ 20
  BeginX     equ 15
  EndX       equ 26
  NoCursor   equ 2000h
  UpCursor   equ 0607h
  PATHCOLOR  equ 111   ; Ярко-белый/Коричневый
  DIRCOLOR   equ 46    ; Желтый/Зеленый
  FILECOLOR  equ 112   ; Черный/Светло-Серый
  MENUCOLOR  equ 112   ; Черный/Белый
  TITLCOLOR  equ 47    ; Ярко-белый/Зеленый
  VIEWCOLOR  equ 63    ; Ярко-белый/Зеленовато-голубой
  CIPHCOLOR  equ 207   ; Blink+Ярко-белый/Красном
  LABLCOLOR  equ 71    ; Белый/Красном
  QUESCOLOR  equ 23    ; Ярко-белый/Красном
  INPUTCOLOR equ 112   ; Черный/Белый
  ERRORCOLOR equ 207   ; Blink+Ярко-белый/Красном
CODE ENDS
