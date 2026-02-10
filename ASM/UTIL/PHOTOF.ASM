;───21.09.90──────────────────────────── Автор: Конюхов Д.Л.─────────;
;                                                                    ;
;                   Копия экрана в файл PHOTOF.TXT                   ;
;                                                                    ;
;────────────────────────────────────────────────────────────────────;
;───────────── Microsoft (R) Macro Assembler  Version 4.0 ───────────;
;────────────────────────────────────────────────────────────────────;
;
title PHOTOF.COM
;
ABS0 SEGMENT AT 0                                ; Сегмент с абсолютной базой
     org     4*9h                                ; Адрес вектора 09h
CLAVIR_INT   dd   ?                              ; Вектор прерывания для клавиатуры 09h
ABS0 ENDS                                        ;

CODE SEGMENT
     org    80h                                  ; Смещение в PSP
LEN_PARAM   label  byte                          ; длины строки параметров
     org    81h                                  ; Смещение в PSP
PARAM_STR   label  byte                          ; строки параметров
     org    100h                                 ; Для преобразования в COM файл
     ASSUME CS:CODE, DS:CODE, ES:CODE            ; Установка сегментных регистров
     jmp  START                                  ; К началу программы
CLAVIR_VECTOR dd  ?                              ; Место для хранения исходного вектора 09h
START:                                           ; Старт
;
;                 Обработка командной строки
;
     mov  DI, 00h                                ; Смещение командной строки в PSP
     sub  CX, CX                                 ; Обнулить CX
     mov  CL, LEN_PARAM                          ; Загрузить длину командной строки
     cmp  CL, 00h                                ; Если CL ноль,
     je   MCS9                                   ; то не обрабатывать строку
MCS1:                                            ; Проверка len(trim(String)) <> 0
     mov  AL, PARAM_STR[DI]                      ; Загрузить символ из командной строки
     cmp  AL, 20h                                ; Если пробел
     jne  MCS3                                   ; завершить обработку строки
     inc  DI                                     ; продолжить сравнение
     loop MCS1                                   ; Цикл
MCS3:                                            ; Метка выхода из цикла
     cmp  CX, 00h                                ; {if} Если пройдена вся строка, а параметров нет,
     jne  MCS4                                   ;
MCS9:                                            ; Метка выхода если CL=0
     mov  SI, 00h                                ;
     mov  CX, 0Dh                                ; Счетчик
MCS6:                                            ;
     mov  AL, OLD_FILE[SI]                       ; то присваиваем файл по умолчанию {photof.txt}
     mov  NAME_FILE[SI], AL                      ;
     cmp  AL, 00h                                ; Если конец строки {00h}, то
     je   MCS5                                   ; закончить присваивание
     inc  SI                                     ;
     loop MCS6                                   ; Цикл присваивания строки
     jmp  MCS5                                   ; перейти на endif
MCS4:                                            ; {else}
     mov  SI, 00h                                ; если есть параметры,
MCS7:                                            ; то присваиваем имя параметра
     mov  AL, PARAM_STR[DI]                      ; Загрузить символ из командной строки
     cmp  AL, 20h                                ; Если пробел {20h}
     je   MCS8                                   ; завершить присваивание строки
     mov  NAME_FILE[SI], AL                      ; Имя файла
     inc  SI                                     ; Увеличить индекс строки имени файла
     inc  DI                                     ; Увеличить индекс строки параметров
     loop MCS7                                   ; Цикл присваивания строки
MCS8:                                            ; Метка выхода из цикла
     mov  NAME_FILE[SI], 00h                     ; Добавить маркер конца строки {00h}
MCS5:                                            ; {endif}
;
;                Начало программы загpузки
;
     sub  AX, AX                                 ; Установка регистра ES
     mov  ES, AX                                 ; на сегмент
     ASSUME ES:ABS0                              ;  ABS0
     mov  AX, word ptr CLAVIR_INT                ; Сохранение первоночального
     mov  BX, word ptr CLAVIR_INT+2              ; вектора обработки
     mov  word ptr CLAVIR_VECTOR, AX             ; прерывания
     mov  word ptr CLAVIR_VECTOR+2, BX           ; 09h
;
;  Во время занесения вектора прерываний прерывания запрещены
;
     cli                                         ; Запретить прерывания
     mov  word ptr CLAVIR_INT, offset _PHOTOF    ; Занесения вектора
     mov  word ptr CLAVIR_INT+2, CS              ; прерывания 09h
     sti                                         ; Разрешить прерывания
     mov  AH, 09h                                ; Сообщение о загрузке
     lea  DX, MSG_LOAD                           ; программы
     int  21h                                    ;
     lea  DX,PRG_END                             ; Занесение адpеса конца пpогpаммы
     int  27h                                    ; Завершить и остаться резидентным
;
;      Эта подпрограмма управляет вызовом прерывания 09h
;
_PHOTOF  PROC  FAR                               ; Начало подпрограммы
     ASSUME CS:CODE, DS:nothing, ES:nothing      ; Установка сегментных регистров
     push AX                                     ; Сохранение регистра AX
     mov  AH,02h                                 ; Соостояние клавиатуpы
     int  16h                                    ; биты - 0...7
     test al,00001000b                           ; ALT
     je   NO_KEY                                 ; paвен 0, not ALT
     in   AL, 60h                                ; Выборка номера клавиши (SCAN - код)
     cmp  AL, 37h                                ; Читать ключ <PtrSc>
     je   DO_POP                                 ; это кнопка вызова?
                                                 ; Да, активизировать DO_POP
NO_KEY:                                          ; нет, уйти на исходный обработчик
     pop  AX                                     ; Восстановление регистра AX
     jmp  CLAVIR_VECTOR                          ; переход на первоночальный обработчик
;
;                    Собственно подпpогpамма
;
DO_POP:
     push AX                                     ; Сохранение номера клавиши
     in   AL, 61h                                ; Взять значение порта управления клавиатурой
     mov  AH, AL                                 ; сохранение его в AH
     or   AL, 80h                                ; Установить бит разрешения для клавиатуры
     out  61h, AL                                ; и вывести его в управляющий порт
                                                 ; (Сигнал об успешном получении символа)
     mov  AL, AH                                 ; Извлечь исходное значение порта
     out  61h, AL                                ; и записать его обратно
                                                 ; (Возврат клавиатуры в нормальный режим)
     pop  AX                                     ; Восстановление номера клавиши
     mov  AL, 20h                                ; Послать сигнал "конец прерывания"
     out  20h, AL                                ; контролеру прерываний 8259
     pop  AX                                     ; Восстановление регистра AX
     push DS                                     ;
     push ES                                     ;
     push BP                                     ;
     push SI                                     ;  Сохранить регистры
     push DI                                     ;
     push AX                                     ;
     push BX                                     ;
     push CX                                     ;
     push DX                                     ;
     mov  AX, CS                                 ; Установка
     mov  DS, AX                                 ; сегментного регистра DS
     ASSUME DS:CODE                              ; на сегмент CODE
     mov  AX, 0B800h                             ; Установка сегментного регистра ES
     mov  ES, AX                                 ; на текстовый экран
     mov  AH, 4Eh                                ; Поиск файла с заданным именем
     mov  CX, 16h                                ; Атрибут файла
     lea  DX, NAME_FILE                          ; Загрузить указатель на спецификацию файла ASCIIZ
     int  21h                                    ;
     jnb  OPEN_FILE                              ; Если файл уже есть
     mov  AH, 3Ch                                ; Создать файл
     mov  CX, 00h                                ; Атрибут файла
     lea  DX, NAME_FILE                          ; Загрузить указатель на спецификацию файла ASCIIZ
     int  21h                                    ;
OPEN_FILE:                                       ;
     mov  AH, 3Dh                                ; Открыть файл
     mov  AL, 11000010b                          ; Атрибут файла (чтение/запись)
     lea  DX, NAME_FILE                          ; Загрузить указатель на спецификацию файла ASCIIZ
     int  21h                                    ;
     jnb  M1                                     ; Если нет ошибки
     jmp  ERROR                                  ; если ошибка
M1:                                              ;
     mov  FILE_ACCESS, AX                        ; Запомнить номер слова доступа
     mov  AH, 42h                                ; Определеить длину и переместить указатель позиции в конец файла
     mov  BX, FILE_ACCESS                        ; Номеp слова доступа
     mov  CX, 00h                                ; Смещение  { Возвращает в DX:AX   }
     mov  DX, 00h                                ; в байтах  { длину файла в байтах }
     mov  AL, 02h                                ; Смещение устанавливаетя относительно конца файла
     int  21h                                    ;
     jb   ERROR                                  ; Ошибка
     mov  DI, 00h                                ; Смещение экрана
     mov  NUMBER_STRING, 0                       ; Номер строки экрана
SCREEN_SAVE:                                     ;
     inc  NUMBER_STRING                          ; Следующая строка экрана
     mov  SI, 00h                                ; Смещение буфера строки
     mov  CX, 80                                 ; Количество символов в строке
STRING_SAVE:                                     ;
     mov  AH, ES:[DI]                            ; Считать символ с экрана
     mov  FILE_BUFFER[SI], AH                    ; Занести его в строку
     inc  SI                                     ; Настроить смещение буфера строки
     inc  DI                                     ; и смещение адреса экрана
     inc  DI                                     ; на следующий символ
     loop STRING_SAVE                            ; Цикл
     mov  CX, 80                                 ; Количество символов в строке
RTRIM_STRING:                                    ; Обрезать пробелы с права
     mov  AH, FILE_BUFFER[SI-1]                  ; Считать символ в строке с конца
     cmp  AH, 20h                                ; Если не пробел
     je   YES_RTRIM                              ;
     cmp  AH, 00h                                ; или не ноль
     jne  NO_RTRIM                               ; прекратить обрезание пробелов
YES_RTRIM:                                       ;
     dec  SI                                     ; Уменьшить смещение буфера строки
     loop RTRIM_STRING                           ; Цикл
NO_RTRIM:                                        ;
     mov  LENGTH_STRING, SI                      ; Длина буфера строки
     mov  FILE_BUFFER[SI], 0Dh                   ; Дописать в строку маркер
     mov  FILE_BUFFER[SI+1], 0Ah                 ; конца строки
     add  LENGTH_STRING, 2                       ; Длина буфера строки + 2
     mov  AH, 40h                                ; Запись в файл
     mov  BX, FILE_ACCESS                        ; Номеp слова доступа
     mov  CX, LENGTH_STRING                      ; Количество записываемых байтов
     lea  DX, FILE_BUFFER                        ; Загрузить указатель на буфер файла
     int  21h                                    ;
     jb   ERROR                                  ; Ошибка
     cmp  NUMBER_STRING, 25                      ; Если не 25 строка
     jne  SCREEN_SAVE                            ; продолжить
     mov  AH, 3Eh                                ; Закрыть файл
     mov  BX, FILE_ACCESS                        ; Номеp слова доступа
     int  21h                                    ;
     jnb  QUIT                                   ; Если все нормально - QUIT
;
;             Обработка ошибка
;
ERROR:                                           ; Метка ошибки
     mov  AH, 48h                                ; Выделить память
     mov  BX, 30                                 ; длиной 30 параграфов (4800 байт)
     int  21h                                    ;
     jb   QUIT                                   ; Если ошибка EXIT
     mov  ES, AX                                 ; Адрес сегмента зарезервированной системной памяти
     push DS                                     ;
     mov  AX, 0B800h                             ; Установка сегментного регистра ES
     mov  DS, AX                                 ; на текстовый экран
     mov  SI, 00h                                ;
     mov  CX, 2000                               ;
SAVE_SCREEN:                                     ; Сохранить экран
     mov  AX, DS:[SI]                            ;
     mov  ES:[SI], AX                            ;
     inc  SI                                     ;
     inc  SI                                     ;
     loop SAVE_SCREEN                            ;
     pop  DS                                     ;
     mov  AH, 03h                                ; Считать позицию курсора
     mov  BH, 00h                                ; Номер страницы
     int  10h                                    ;
     mov  CURSORX, DL                            ; Запомнить позицию курсора
     mov  CURSORY, DH                            ;
     mov  AH, 02h                                ; Установить позицию курсора
     mov  DH, 24                                 ; на последнюю строку
     mov  DL, 00h                                ;
     mov  BH, 00h                                ; Номер страницы
     int  10h                                    ;
     mov  AH, 09h                                ; Вывод сообщения об ошибке
     lea  DX, MSG_ERROR                          ; Загрузить адрес строки
     int  21h                                    ;
     mov  AH, 00h                                ; Пауза (Ввод знака)
     int  16h                                    ;
     mov  AH, 02h                                ; Установить стаpую позицию курсора
     mov  DL, CURSORX                            ;
     mov  DH, CURSORY                            ;
     mov  BH, 00h                                ; Номер страницы
     int  10h                                    ;
     push DS                                     ;
     mov  AX, 0B800h                             ; Установка сегментного регистра ES
     mov  DS, AX                                 ; на текстовый экран
     mov  SI, 00h                                ;
     mov  CX, 2000                               ;
RESTORE_SCREEN:                                  ; Восстановить экран
     mov  AX, ES:[SI]                            ;
     mov  DS:[SI], AX                            ;
     inc  SI                                     ;
     inc  SI                                     ;
     loop RESTORE_SCREEN                         ;
     pop  DS                                     ;
     mov  AH, 49h                                ; Освободить выделенную память
     int  21h                                    ;
;
;                 Выход из прерывания
;
QUIT:                                            ; Метка выхода
     pop  DX                                     ;
     pop  CX                                     ;
     pop  BX                                     ;
     pop  AX                                     ;  Восстановить регистры
     pop  DI                                     ;
     pop  SI                                     ;
     pop  BP                                     ;
     pop  ES                                     ;
     pop  DS                                     ;
     ASSUME CS:CODE, DS:nothing, ES:nothing      ; Установка сегментных регистров
     iret                                        ; Возврат из прерывания
_PHOTOF  ENDP                                    ; Конец  подпрограммы
;
;                             Переменные
;
MSG_LOAD      db 'Резидентная программа PHOTOF для ЭВМ типа IBM PC, XT и AT загpужена.',10,13
              db 'Копия (c) 1990  Автор: Конюхов Д.Л.  Версия 1.0',10,13,10,13
              db 'PHOTOF [<Имя файла{PHOTOF.TXT}>]',10,13,10,13
              db 'Вызов <ALT>+<PtrSc> = фото экрана в текстовый файл',10,13,'$'
NAME_FILE     db 50h dup(?)                      ; Спецификация файла ASCIIZ
OLD_FILE      db 'photof.txt',0                  ; Спецификация файла ASCIIZ по умолчанию
FILE_ACCESS   dw  ?                              ; Номер слова доступа
LENGTH_STRING dw  ?                              ; Длина строки
FILE_BUFFER   db 82 dup (?)                      ; Буфер строки
NUMBER_STRING db ?                               ; Номер строки экрана
MSG_ERROR     db 10,13,10,13,'Извените... Ошибка PHOTOF!'
              db 10,13,10,13,'Продолжить - любая клавиша...',10,13,'$'
CURSORX       db  ?                              ;
CURSORY       db  ?                              ;
;
;                      Конец программы
;
PRG_END   LABEL BYTE                             ; Вектор конца программы
;
CODE  ENDS
      END
