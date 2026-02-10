;───21.09.90──────────────────────────── Автор: Конюхов Д.Л.─────────;
;                                                                    ;
;                       Копия экрана в файл                          ;
;                                                                    ;
;────────────────────────────────────────────────────────────────────;
;───────────── Microsoft (R) Macro Assembler  Version 4.0 ───────────;
;────────────────────────────────────────────────────────────────────;
;
title PHOTOPRN.ASM
LEN_BUFFER=50
;
CODE SEGMENT
     ASSUME CS:CODE, DS:CODE  ; Установка сегментных регистров
     org    100h           ; Для преобразования в COM файл
BEGINEN:
     jmp  START           ; К началу программы
presence  dw 4376h        ; код присутствия
_PHOTOPRN  PROC  FAR                               ; Начало подпрограммы
     ASSUME CS:CODE, DS:nothing, ES:nothing      ; Установка сегментных регистров
;
;      Эта подпрограмма управляет вызовом прерывания 17h
;
     cmp  AH, 00h
     je   WRITE_PRN
     mov  AH, 00h
     ret  2
;
;                    Собственно подпpогpамма
;
WRITE_PRN:
     push BX              ; --//--
     mov  BX, cs:SIZE_BUFFER
     mov  cs:FILE_BUFFER[BX], AL
     cmp  cs:SIZE_BUFFER, LEN_BUFFER
     je   WRITES
     inc  cs:SIZE_BUFFER
     mov  AH, 00h
     ret  2
WRITES:
     mov  cs:SIZE_BUFFER, 0
     pop  BX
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
     mov  AH, 40h               ; Запись в файл
     mov  BX, FILE_ACCESS       ; Номеp слова доступа
     mov  CX, LEN_BUFFER        ; Количество записываемых байтов
     lea  DX, FILE_BUFFER       ; Загрузить указатель на буфер файла
     int  21h                   ;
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
     mov  AH, 00h
     ret  2               ; Возврат из прерывания
_PHOTOPRN  ENDP           ; Конец  подпрограммы
;
;                   Переменные резидентной части PHOTOPRN
;
NAME_FILE     db 'PHOTOPRN.txt',0   ; Спецификация файла ASCIIZ
FILE_ACCESS   dw  0          ; Номер слова доступа
FILE_BUFFER   db  LEN_BUFFER dup(0)  ; Буфер
SIZE_BUFFER   dw  0
PRG_END   LABEL BYTE         ; Вектор конца программы
;
;                 Начало программы загpузки
;
START:                                           ; Старт
;
     push cs              ; подготовим сегменты
     pop  ds              ; --//--
     ASSUME DS:CODE       ; на сегмент CODE
     mov  AX, 3517h       ; прочитаем адрес INT 17
     int  21h             ; --//--
     mov  AX, ES:[bx-2]   ; проверим присутствие
     cmp  AX, CS:presence ; программа в памяти
     je   already         ; уже загружено, выход
     cli                  ; критический участок
     lea  DX, _PHOTOPRN   ; адрес подпрограммы
     mov  AX, 2517h       ; функция установки вектора
     int  21h             ; установим вектор INT 17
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
;                 Переменные не резидентной части PHOTOPRN
;
LOADED        db 'Программа PHOTOPRN уже загружена.',10,13,10,13,'$'
MSG_LOAD      db 'Резидентная программа PHOTOPRN для ЭВМ типа IBM загpужена.',10,13
              db 'Копия (c) 1996  Автор: Конюхов Д.Л.  Версия 1.0',10,13,10,13
              db 'PHOTOPRN [<Имя файла{PHOTOPRN.TXT}>]',10,13,10,13,'$'
;
;                          Конец программы
;
CODE  ENDS
      END	BEGINEN
