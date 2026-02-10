;───21.05.91──────────────────────────── Автор: Конюхов Д.Л.─────────;
;                      Программа шифровальщик                        ;
;                 (внешние процедуры и переменные)                   ;
;────────────────────────────────────────────────────────────────────;
;───────────── Microsoft (R) Macro Assembler  Version 4.0 ───────────;
;────────────────────────────────────────────────────────────────────;
;
;title CIPHEE.INC
;
CODE SEGMENT PUBLIC
; Процедуры
     EXTRN  _INITDISPLAY:NEAR
     EXTRN  _GOTOXY:NEAR
     EXTRN  _WHEREXY:NEAR
     EXTRN  _WRITEC:NEAR
     EXTRN  _WRITES:NEAR
     EXTRN  _READS:NEAR
     EXTRN  _GETDIR:NEAR
     EXTRN  _SETDTA:NEAR
     EXTRN  _FINDFIRST:NEAR
     EXTRN  _FINDNEXT:NEAR
     EXTRN  _READKEY:NEAR
     EXTRN  _PRESKEY:NEAR
     EXTRN  _FILLCHAR:NEAR
     EXTRN  _LEN:NEAR
     EXTRN  _LTRIM:NEAR
     EXTRN  _RTRIM:NEAR
     EXTRN  _CONCAT:NEAR
     EXTRN  _DELETE:NEAR
     EXTRN  _INSERT:NEAR
     EXTRN  _GIVES:NEAR
     EXTRN  _OPENF:NEAR
     EXTRN  _READF:NEAR
     EXTRN  _WRITEF:NEAR
     EXTRN  _CLOSEF:NEAR
     EXTRN  _SEEKF:NEAR
     EXTRN  _RECNOF:NEAR
     EXTRN  _BOXDRAW:NEAR
     EXTRN  _SAVESCREEN:NEAR
     EXTRN  _RESTSCREEN:NEAR
     EXTRN  _RANDOMIZE:NEAR
     EXTRN  _RANDOM:NEAR
     EXTRN  _PATHEXEC:NEAR
; Переменные
     EXTRN  MASMLIB_END:BYTE
     EXTRN  ERROR:WORD
     EXTRN  TextAttr:BYTE
     EXTRN  NumbScrn:BYTE
     EXTRN  RegmScrn:BYTE
     EXTRN  SegmScrn:WORD
     EXTRN  MaxTextX:BYTE
     EXTRN  MaxTextY:BYTE
     EXTRN  EditKey1:BYTE
     EXTRN  EditKey2:BYTE
CODE ENDS
