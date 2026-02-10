;───21.09.90──────────────────────────── Автор: Конюхов Д.Л.─────────;
;                                                                    ;
;                       Копия экрана в файл                          ;
;                                                                    ;
;────────────────────────────────────────────────────────────────────;
;───────────── Microsoft (R) Macro Assembler  Version 4.0 ───────────;
;────────────────────────────────────────────────────────────────────;
;
title PHOTOFT.ASM
;
CODE SEGMENT
     org    80h            ; Смещение в PSP
LEN_PARAM   label  byte    ; длины строки параметров
     org    81h            ; Смещение в PSP
PARAM_STR   label  byte    ; строки параметров
     org    100h           ; Для преобразования в COM файл
     ASSUME CS:CODE, DS:CODE  ; Установка сегментных регистров
     jmp  START           ; К началу программы
presence  dw 4376h        ; код присутствия
_PHOTOF  PROC  FAR                               ; Начало подпрограммы
     ASSUME CS:CODE, DS:nothing, ES:nothing      ; Установка сегментных регистров
;
;      Эта подпрограмма управляет вызовом прерывания 09h
;
     push AX              ; Сохранение регистра AX
     in   AL, 60h         ; Выборка номера клавиши (SCAN - код)
     cmp  AL, 37h         ; скан код нажатия <PtrSc> ?
     je   DO_POP          ; Да, активизировать DO_POP
     pop  AX              ; Восстановление регистра AX
     db   0EAh            ; первый байт инструкции JMP FAR
old9o dw  ?               ; сюда при загрузку занесем смещение
old9s dw  ?               ; а сюда - сегмент программы BIOS INT 09
;
;                    Собственно подпpогpамма
;
DO_POP:
     push AX              ; Сохранение номера клавиши
     in   AL, 61h         ; Взять значение порта управления клавиатурой
     mov  AH, AL          ; сохранение его в AH
     or   AL, 80h         ; Установить бит разрешения для клавиатуры
     out  61h, AL         ; и вывести его в управляющий порт
                          ; (Сигнал об успешном получении символа)
     mov  AL, AH          ; Извлечь исходное значение порта
     out  61h, AL         ; и записать его обратно
                          ; (Возврат клавиатуры в нормальный режим)
     pop  AX              ; Восстановление номера клавиши
     mov  AL, 20h         ; Послать сигнал "конец прерывания"
     out  20h, AL         ; контролеру прерываний 8259
     pop  AX              ; Восстановление регистра AX
     push DS              ; Сохранить регистры
     push ES              ; --//--
     push BP              ; --//--
     push SI              ; --//--
     push DI              ; --//--
     push AX              ; --//--
     push BX              ; --//--
     push CX              ; --//--
     push DX              ; --//--
     push cs              ; подготовим сегменты
     pop  ds              ; --//--
     ASSUME DS:CODE       ; на сегмент CODE
     mov  AH, 0Fh         ; Характеристики экрана
     int  10h             ;
     dec  AH              ; MaxTextX - 1
     mov  MaxTextX, AH    ; Максимальная колонка дисплея
     mov  NumbScrn, BH    ; Страница
     cmp  AL, 0FFh        ; Проверка на режим 80 * 43
     je   YES_EGA         ;
     mov  MaxTextY, 24    ; Максимальная строка дисплея для CGA
     jmp  NO_EGA          ;
YES_EGA:                  ;
     mov  MaxTextY, 42    ; Максимальная строка дисплея для EGA
NO_EGA:                   ;
     mov  AH, 4Eh         ; Поиск файла с заданным именем
     mov  CX, 16h         ; Атрибут файла
     lea  DX, NAME_FILE   ; Загрузить указатель на спецификацию файла ASCIIZ
     int  21h             ;
     jnb  OPEN_FILE       ; Если файл уже есть
     mov  AH, 3Ch         ; Создать файл
     mov  CX, 00h         ; Атрибут файла
     lea  DX, NAME_FILE   ; Загрузить указатель на спецификацию файла ASCIIZ
     int  21h             ;
OPEN_FILE:                ;
     mov  AH, 3Dh         ; Открыть файл
     mov  AL, 11000010b   ; Атрибут файла (чтение/запись)
     lea  DX, NAME_FILE   ; Загрузить указатель на спецификацию файла ASCIIZ
     int  21h             ;
     mov  FILE_ACCESS, AX ; Запомнить номер слова доступа
     mov  AH, 42h         ; переместить указатель позиции в конец файла
     mov  BX, FILE_ACCESS ; Номеp слова доступа
     mov  CX, 00h         ; Смещение  { Возвращает в DX:AX   }
     mov  DX, 00h         ; в байтах  { длину файла в байтах }
     mov  AL, 02h         ; Смещение устанавливаетя относительно конца файла
     int  21h             ;
     mov  ROW, 0          ; Номер строки экрана
SCREEN_SAVE:                    ;
     mov  SI, 00h               ; Смещение буфера строки
     mov  COL, 0                ; строка
STRING_SAVE:                    ;
     mov  AH, 02h               ; Установить позицию курсора
     mov  DH, ROW               ; строка
     mov  DL, COL               ; колонка
     mov  BH, NumbScrn          ; Страница
     int  10h                   ;
     mov  AH, 08h               ; Считать символ
     mov  BH, NumbScrn          ; Страница
     int  10h                   ;
     mov  FILE_BUFFER[SI], AL   ; Занести его в строку
     mov  AL, COL               ;
     cmp  AL, MaxTextX          ; Последняя строка
     je   RTRIM_STRING          ;
     inc  SI                    ; Настроить смещение буфера строки
     inc  COL                   ; Настроить X
     jmp  STRING_SAVE           ;
RTRIM_STRING:                   ; Обрезать пробелы с права
     mov  AH, FILE_BUFFER[SI]   ; Считать символ в строке с конца
     cmp  AH, 20h               ; Если не пробел
     jne  NO_RTRIM              ; прекратить обрезание пробелов
     dec  SI                    ; Уменьшить смещение буфера строки
     jmp  RTRIM_STRING          ; Цикл
NO_RTRIM:                       ;
     inc  SI                    ;
     mov  FILE_BUFFER[SI], 0Dh  ; Дописать в строку маркер
     inc  SI                    ;
     mov  FILE_BUFFER[SI], 0Ah  ; конца строки
     inc  SI                    ;
     mov  AH, 40h               ; Запись в файл
     mov  BX, FILE_ACCESS       ; Номеp слова доступа
     mov  CX, SI                ; Количество записываемых байтов
     lea  DX, FILE_BUFFER       ; Загрузить указатель на буфер файла
     int  21h                   ;
     mov  AL, ROW               ;
     cmp  AL, MaxTextY          ; Последняя строка
     je   QUIT_SCREEN_SAVE      ;
     inc  ROW                   ; Настроить Y
     jmp  SCREEN_SAVE           ; продолжить
QUIT_SCREEN_SAVE:               ;
     mov  AH, 3Eh         ; Закрыть файл
     mov  BX, FILE_ACCESS ; Номеp слова доступа
     int  21h             ;
;
;                 Выход из прерывания
;
     pop  DX              ; Восстановить регистры
     pop  CX              ; --//--
     pop  BX              ; --//--
     pop  AX              ; --//--
     pop  DI              ; --//--
     pop  SI              ; --//--
     pop  BP              ; --//--
     pop  ES              ; --//--
     pop  DS              ; --//--
     ASSUME CS:CODE, DS:nothing, ES:nothing      ; Установка сегментных регистров
     iret                 ; Возврат из прерывания
_PHOTOF  ENDP             ; Конец  подпрограммы
;
;                   Переменные резидентной части PHOTOF
;
NAME_FILE     db 'photoft.txt',0   ; Спецификация файла ASCIIZ
              db 50 dup(?)
NumbScrn      db  ?        ; Страница
MaxTextX      db  ?        ; Максимальная колонка дисплея
MaxTextY      db  ?        ; Максимальная строка дисплея
FILE_ACCESS   dw  ?          ; Номер слова доступа
FILE_BUFFER   db 82 dup (?)  ; Буфер строки
ROW           db  ?          ; Курсор Y
COL           db  ?          ; Курсор X
PRG_END   LABEL BYTE     ; Вектор конца программы
;
;                 Начало программы загpузки
;
START:                                           ; Старт
;
;                 Обработка командной строки
;
     sub  CX, CX              ; Обнулить CX
     mov  CL, LEN_PARAM       ; Загрузить длину командной строки
     cmp  CL, 00h             ; Если CL ноль,
     je   NO_PARAM            ; то не обрабатывать строку
     mov  DI, 00h             ; Смещение командной строки в PSP
MCS1:                         ; Проверка len(trim(String)) <> 0
     mov  AL, PARAM_STR[DI]   ; Загрузить символ из командной строки
     cmp  AL, 20h             ; Если не пробел
     jne  MCS2                ; начать обработку строки
     inc  DI                  ; продолжить сравнение
     loop MCS1                ; Цикл
MCS2:                         ; Метка выхода из цикла
     cmp  CX, 00h             ; {if} Если пройдена вся строка, а параметров нет,
     je   NO_PARAM            ; то не обрабатывать строку
     mov  SI, 00h             ; {else} если есть параметры,
MCS3:                         ; то присваиваем имя параметра
     mov  AL, PARAM_STR[DI]   ; Загрузить символ из командной строки
     cmp  AL, 20h             ; Если пробел {20h}
     je   MCS4                ; завершить присваивание строки
     mov  NAME_FILE[SI], AL   ; Имя файла
     inc  SI                  ; Увеличить индекс строки имени файла
     inc  DI                  ; Увеличить индекс строки параметров
     loop MCS3                ; Цикл присваивания строки
MCS4:                         ; {endif}
     mov  NAME_FILE[SI], 00h  ; Добавить маркер конца строки {00h}
NO_PARAM:                     ;
     mov  AX, 3509h       ; прочитаем адрес INT 09
     int  21h             ; --//--
     mov  AX, ES:[bx-2]   ; проверим присутствие
     cmp  AX, CS:presence ; программа в памяти
     je   already         ; уже загружено, выход
     mov  CS:old9o, BX    ; модифицируем код
     mov  CS:old9s, ES    ; --//--
     cli                  ; критический участок
     lea  DX, _PHOTOF     ; адрес подпрограммы
     mov  AX, 2509h       ; функция установки вектора
     int  21h             ; установим вектор INT 09
     sti                  ; конец критического участка
     mov  AH, 09h         ; Сообщение о загрузке
     lea  DX, MSG_LOAD    ; программы
     int  21h             ;
     lea  DX, PRG_END     ; Занесение адpеса конца пpогpаммы
     int  27h             ; Завершить и остаться резидентным
already:                  ;
     push CS              ; подготовим сегменты
     pop  DS              ; --//--
     lea  DX, LOADED      ; адрес сообщения об ошибке
     mov  AX, 0900h       ; функция вывода строки
     int  21h             ; выведем сообщение об ошибке
     int  20h             ; и завершим работу
;
;                 Переменные не резидентной части PHOTOF
;
LOADED        db 'Программа PHOTOFT уже загружена.',10,13,10,13
              db 'Вызов <PtrSc>.',10,13,'$'
MSG_LOAD      db 'Резидентная программа PHOTOFT для ЭВМ типа IBM PC, XT и AT загpужена.',10,13
              db 'Копия (c) 1990  Автор: Конюхов Д.Л.  Версия 1.0',10,13,10,13
              db 'PHOTOFT [<Имя файла{PHOTOFT.TXT}>]',10,13,10,13
              db 'Вызов <PtrSc> = фото экрана в текстовый файл',10,13,'$'
;
;                          Конец программы
;
CODE  ENDS
      END
