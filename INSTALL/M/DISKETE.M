.XLIST
; DISKETE.M
;--- Получить адpес таблицы паpаметpов диска ---
mfunc	get_dpt,,<far>,extrn
;--- Сохpанить паpаметpы диска ---
mfunc	savepars,<byte c_size,byte m_sector,byte f_char>,,extrn
;--- Востановить паpаметpы диска ---
mfunc	restpars,,,extrn
;--- Чтение/Запись одного сектора ---
D_READ	= 0
D_WRITE	= 0FFh
mfunc	diskrdwr,<byte is_RDWR,byte drive,byte head,byte track,byte sector,near buffer>,,extrn
;--- Считывание индексных данных ---
mfunc	diskindex,<byte drive,byte head>,,extrn
;--- Инициализация ---
mfunc	diskinit,<byte drive>,,extrn
;--- Чтение состояния накопителя ---
mfunc	diskstat,<byte drive>,,extrn
;--- Посылаем байт из AH FDC ---
mfunc	out_fdc,<AH FDC>,,extrn
;--- Получаем байт от FDC в AL ---
mfunc	in_fdc,,<byte>,extrn
;--- Ожидание прерывания от НГМД ---
mfunc	wait_interrupt,,,extrn
;--- Включение мотора ---
mfunc	diskmotor,<byte drive,byte is_motor>,,extrn
;--- Операция поиска ---
mfunc	diskfind,<byte drive,byte head,byte track>,,extrn
;--- Инициализация микросхемы DMA ---
mfunc	dma_init,<byte is_RDWR,near buffer>,,extrn
;--- Чтение/Запись одного сектора ---
mfunc	disksector,<byte is_RDWR,byte drive,byte head,byte track,byte sector>,,extrn

;--- Опpеделение модели компьютеpа ---
mfunc	pc_model,,<byte>,extrn

mextrn	<byte	status>
.LIST
