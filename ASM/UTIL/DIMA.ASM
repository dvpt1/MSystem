CODE SEGMENT
     ASSUME CS:CODE,DS:CODE
     ORG    100H
; ЋзЁбвЁвм нЄа ­
     MOV  AL,0
     MOV  CH,0
     MOV  CL,0
     MOV  DH,24
     MOV  DL,79
     MOV  BH,15
     MOV  AH,07H
     INT  10H
; “бв ­®ўЁвм Єгаб®а
     MOV  DH,0
     MOV  DL,0
     MOV  BH,0
     MOV  AH,02H
     INT  10H
; ‚лўҐбвЁ бва®Єг бЁ¬ў®«®ў
     LEA  SI, MESSAGE
     CALL PRINT_MSG
; Ћ¦Ё¤ ­ЁҐ ўў®¤  бЁ¬ў®«  б Є« ўЁ вгал
     MOV  AH,07H
     INT  21H
; ЋзЁбвЁвм нЄа ­
     MOV  AL,0
     MOV  CH,0
     MOV  CL,0
     MOV  DH,24
     MOV  DL,79
     MOV  BH,0
     MOV  AH,07H
     INT  10H
; ‚®§ўа в ў DOS
     INT  20H
; Џ®¤Їа®Ја ¬¬  ўлў®¤  бва®ЄЁ
PRINT_MSG PROC NEAR
     PUSH DS
     MOV  AX, 0B800H
     MOV  DS, AX
     MOV  DI, 0
     MOV  AH, 11110001B
NEW_CHAR:
     MOV  AL, CS:[SI]
     CMP  AL,13
     JNE  OUTPUT
     POP  DS
     RET
OUTPUT:
     MOV  DS:[DI],AX
     INC  SI
     INC  DI
     INC  DI
     JMP  NEW_CHAR
PRINT_MSG ENDP
; ‘ва®Є  бЁ¬ў®«®ў
MESSAGE DB 'ЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫ'
        DB 'ЫЫ                                                                            ЫЫ'
        DB 'ЫЫ                                                                            ЫЫ'
        DB 'ЫЫ                                                                            ЫЫ'
        DB 'ЫЫ                   ЫЯЯЯЫ      Ы     ЫЫ   ЫЫ       ЫЫ        ЫЯЫ             ЫЫ'
        DB 'ЫЫ                  Ы    Ы      Ы    Ы Ы   Ы Ы     Ы Ы       Ы  Ы             ЫЫ'
        DB 'ЫЫ                 Ы     Ы      Ы   Ы  Ы   Ы  Ы   Ы  Ы      Ы   Ы             ЫЫ'
        DB 'ЫЫ                Ы      Ы      Ы  Ы   Ы   Ы   Ы Ы   Ы     ЫЯЯЯЯЫ             ЫЫ'
        DB 'ЫЫ                Ы      Ы      Ы Ы    Ы   Ы    Ы    Ы    Ы     Ы             ЫЫ'
        DB 'ЫЫ             ЫЯЯЯЯЯЯЯЯЯЯЯЯЫ   ЫЫ     Ы   Ы         Ы   Ы      Ы   ЫЫ        ЫЫ'
        DB 'ЫЫ                                                                   Я        ЫЫ'
        DB 'ЫЫ                                                                            ЫЫ'
        DB 'ЫЫ     ЫЯЯЫ   ЫЯЯЯЫЯЯЯЫ Ы       Ы ЫЯЯЯЫ  ЫЯЯЯЫЯЯЯЫ Ы         ЫЯЯЫ  ЬЯЯЯЫ  Ы   ЫЫ'
        DB 'ЫЫ    Ы    Ы      Ы     ЫЫ     ЫЫ Ы          Ы     Ы        Ы     Ы    Ы  Ы   ЫЫ'
        DB 'ЫЫ   Ы      Ы     Ы     Ы Ы   Ы Ы Ы          Ы     Ы       Ы      Ы    Ы  Ы   ЫЫ'
        DB 'ЫЫ   Ы      Ы     Ы     Ы  Ы Ы  Ы ЫЯЯ        Ы     ЫЯЯЯЯЬ  Ы       ЯЬЬЬЫ  Ы   ЫЫ'
        DB 'ЫЫ   Ы      Ы     Ы     Ы   Ы   Ы Ы          Ы     Ы     Ы Ы          ЫЫ  Ы   ЫЫ'
        DB 'ЫЫ    Ы    Ы      Ы     Ы       Ы Ы          Ы     Ы     Ы  Ы        Ы Ы  Ы   ЫЫ'
        DB 'ЫЫ     ЫЬЬЫ       Ы     Ы       Ы ЫЬЬЬЬЫ     Ы     ЫЬЬЬЬЯ    ЫЬЬЫ   Ы  Ы  Ь   ЫЫ'
        DB 'ЫЫ                                                                            ЫЫ'
        DB 'ЫЫ                                                                            ЫЫ'
        DB 'ЫЫ                                                                            ЫЫ'
        DB 'ЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫЫ'
        DB 13
;
CODE ENDS
     END
