;ДДД21.05.91ДДДДДДДДДДДДДДДДДДДДДДДДДДДД Ђўв®а: Љ®­ое®ў „.‹.ДДДДДДДДД;
;                      Џа®Ја ¬¬  иЁда®ў «мйЁЄ                        ;
;                          (¬ Єа®Є®¬ ­¤л)                            ;
;ДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДД;
;ДДДДДДДДДДДДД Microsoft (R) Macro Assembler  Version 4.0 ДДДДДДДДДДД;
;ДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДД;
;
;title CIPHEM.INC
;
;ДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДД;
PICTURET	MACRO  X, Y, P
	mov  BL, X
	mov  BH, Y
	lea  SI, P
	call _PICTURET
		ENDM
;ДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДД;
LESS	MACRO  DirX, DirY
	push DS
	lea  AX, DirY
	push AX
	push DS
	lea  AX, DirX
	push AX
	call LessName
	ENDM
;ДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДД;
QUICKSORT  MACRO  L, R
	mov  AX, R
	push AX
	mov  AX, L
	push AX
	call _QuickSort
	ENDM
