; READ.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mmacros.mac
include	sys.mac
include	conio.mac
include	string.mac
include	mem.mac
include	stov.mac
include	mbios.mac
include	mouse.mac
include	kbd.mac
include	key.m
include	color.m
include	say.m
include	read.e

;	_UserFunc
$define	__DI	DI
mfunc	_DI,<byte mode,word curget,near pntget>,<word>
mfunc	readredraw
mfunc	readmouse,,<dword>

.CODE

common	<word	CountRead 0>		; Количество GET
common	<word	PointerRead NIL>	; Указатель на GET
common	<byte	isins	TRUE>		; Вставка/Замена
common	<byte	isdata	FALSE>		; Изм.данных

private	<byte mould_all 0>
private	<byte mould_float <<'-.'>>>
private	<byte mould_dec <<'0123456789',0>>>
private	<byte mould_hex <<'0123456789ABCDEF',0>>>

;------ Включает редактирование текущих GETов
func	read,<word curget,near _UserFunc>,<SI,DI>,24,public
	cntget		EQU	word ptr [BP]-2		; Количество
	pntget		EQU	word ptr [BP]-4		; Указатель
	len		EQU	word ptr [BP]-6		; Длина редакт. строки
	pos		EQU	word ptr [BP]-8		; Текущая поз. в редакт. строке
	xpos		EQU	byte ptr [BP]-9		; Относ. коорд. курс. тек. GET
	ypos		EQU	byte ptr [BP]-10	; --//--
	pvalue		EQU	word ptr [BP]-12	; Указ. на тек. редакт. перем. GET
	pformat		EQU	word ptr [BP]-14	; Указ. на тек. формат ред. перем.
	mould		EQU	word ptr [BP]-16	; Шаблон вывод. символов
	chedit		EQU	word ptr [BP]-18	; Указат. на редакт. строку
	done		EQU	byte ptr [BP]-19
	old_color	EQU	byte ptr [BP]-20
	old_curget	EQU	word ptr [BP]-22
	old_pos		EQU	word ptr [BP]-24
	if$	<<<CX cs:CountRead> e NIL>>
	  exit
	endif$
	getcolor ,<old_color>
	mov	cs:isdata, FALSE
	mov	cntget, CX
	if$	<<curget b <AX 1>>>
	  mov	curget, AX
	endif$
	if$	<curget a CX>
	  mov	curget, CX
	endif$
	mov	AX, cs:PointerRead
	mov	pntget, AX
	mov	cs:CountRead, 0000h
	mov	cs:PointerRead, NIL
	mov	AX, SIZEREAD
	mul	CX
	release	<* pntget,AX>
	mov	old_curget, 0
	mov	word ptr cs:key_AL, 0
	mov	done, TRUE
	while	<done e TRUE> {
	 if$	<<<AX curget> ne old_curget>> {
	  mov	old_curget, AX
	  mov	pos, 1
	  mov	old_pos, 0
	  getmem	<1>,<chedit>	; мин. разм. памяти под переменную
	  mov	AX, curget
	  dec	AX
	  mindex SI, AX, SIZEREAD
	  add	SI, pntget
	  mov	DL, [SI]
	  mov	xpos, DL
	  mov	DH, [SI]+1
	  mov	ypos, DH
	  mov	DI, [SI]+2
	  mov	pvalue, DI
	  mov	BX, [SI]+4
	  mov	pformat, BX
	  mov	AX, [BX]
	  add	BX, 2	; указ. на числовой парам. формата
	  switch AX,<'S%','C%','B%','W%','D%','F%','B$','W$'> {
	  case	1 {
	   strlen <* DI>,<len>
	   strcpy <* chedit,* DI>
	   mov	AX, offset cs:mould_all
	  case	2 {
	   stow <* BX>,<len>
	   memcpy <* chedit,* DI,len>
	   mov	AX, offset cs:mould_all
	  case	3 {
	   stow <* BX>,<len>
	   btos <[DI],* chedit,len>
	   mov	AX, offset cs:mould_dec
	  case	4 {
	   stow <* BX>,<len>
	   wtos <[DI],* chedit,len>
	   mov	AX, offset cs:mould_dec
	  case	5
	   stow <* BX>,<len>
	   dtos <[DI],* chedit,len>
	   mov	AX, offset cs:mould_dec
	  case	6
	   stow <* BX>,<len>
	   ftos <[DI],* chedit,len>
	   mov	AX, offset cs:mould_float
	  case	7
	   mov	word ptr len, 2
	   btosh <[DI],* chedit>
	   mov	AX, offset cs:mould_hex
	  case	8
	   mov	word ptr len, 4
	   wtosh <[DI],* chedit>
	   mov	AX, offset cs:mould_hex
	  endcase
	  mov	mould, AX	; шаблон
	  mov	DX, len
	  inc	DX		; + ,0 до кучи
	  release <* chedit,DX>	; действ. разм. памяти
	  if$	<<<AX pos> b 1 OR>,AX a len>
	   mov	pos, 1
	  endif$
	 endif$
	 if$	<<<AX pos> ne old_pos>>
	  mov	old_pos, AX
	  mouse_off
	  setcolor <cs:GetAttr>
	  gotoxy <xpos,ypos>
	  cputg <* chedit,len,pos>
	  mouse_on
	 endif$
	 if$	<<<DI _UserFunc> ne NIL>>
	  setcolor <old_color>
	  _DI	<0,curget,* pntget>,<AX>
	  switch AX,<0,2,3>
	  case	1
	   mov	done, FALSE
	   break {
	  case	2
	   readredraw
	   mov	old_curget, 0
	   continue {
	  case	3
	   mov	old_curget, 0
	   continue {
	  endcase
	 endif$
	 inkey
	 mov	AL, cs:key_mouse
	 switch AL,<1,2>
	 case	1
	  readmouse	;,<AX DX>
	  if$	<AX ne 0>
	   mov	pos, DX
	   if$	<AX ne curget>
	    mov	curget, AX
	    if$	<<<BL cs:key_press> ne 0>>
	     mov	word ptr cs:key_AL, CRKEY
	    endif$
	   endif$
	  endif$
	 case	2
	  if$	<<<BL cs:key_press> ne 0>>
	   mov	word ptr cs:key_AL, ESCKEY
	  endif$
	 endcase
	 if$	<<<DI _UserFunc> ne NIL>>
	  setcolor <old_color>
	  _DI	<1,curget,* pntget>,<AX>
	  switch AX,<0,2,3>
	  case	1
	   mov	done, FALSE
	   break {
	  case	2
	   readredraw
	   mov	old_curget, 0
	   continue {
	  case	3
	   mov	old_curget, 0
	   continue {
	  endcase
	 endif$
	 mov	AL, cs:key_AL
	 switch AL,<NULLKEY,DELLKEY,CTRLUKEY,CRKEY,ESCKEY> {
	  push	DS
	  push CS
	  pop	DS
	  strchr <cs:key_AL,* mould>,<AX>
	  mov	SI, mould
	  mov	DL, [SI]
	  pop	DS
	  if$	<DL e 0 or,AX ne 0>
	   if$	<cs:isins e TRUE>
	    mov	DI, chedit
	    add	DI, len
	    dec	DI
	    mov	SI, DI
	    dec	SI
	    mov	CX, len
	    sub	CX, pos
	    memcopy	<* DI,* SI,CX>	; s[len]<--s[len-1]
	   endif$
	   mov	DI, chedit		; s[pos] = key_AL
	   add	DI, pos
	   dec	DI
	   mov	AL, cs:key_AL
	   mov	[DI], AL
	   mov	cs:isdata, TRUE
	   if$	<<<AX pos> b len>>
	    inc word ptr pos
	   else$
	    if$	<<<AX curget> b cntget>>
	     inc	word ptr curget
	    else$
	     mov	done, FALSE
	    endif$
	   endif$
	  endif$
	 case	1 {
	  mov	AH, cs:key_AH
	  switch AH,<LEFTKEY,RIGHTKEY,UPKEY,DOWNKEY,HOMEKEY,ENDKEY,PGUPKEY,PGDNKEY,DELRKEY,INSKEY> {
	  case	1 {
	   if$	<<<AX pos> a 1>>
	    dec	word ptr pos
	   else$
	    if$	<<<AX curget> a 1>>
	     dec	word ptr curget
	    else$
	     mov	AX, cntget
	     mov	curget,AX
	    endif$
	   endif$
	  case	2 {
	   if$	<<<AX pos> b len>>
	    inc	word ptr pos
	   else$
	    if$	<<<AX curget> b cntget>>
	     inc	word ptr curget
	    else$
	     mov	AX, 1
	     mov	curget,AX
	    endif$
	   endif$
	  case	3 {
	   if$	<<<AX curget> a 1>>
	    dec	word ptr curget
	   else$
	    mov	AX, cntget
	    mov	curget,AX
	   endif$
	  case	4 {
	   if$	<<<AX curget> b cntget>>
	    inc	word ptr curget
	   else$
	    mov	AX, 1
	    mov	curget,AX
	   endif$
	  case	5 {
	   if$	<<<AX pos> a 1>>
	    mov	AX, 1
	    mov	pos, AX
	   else$
	    if$	<<<AX curget> a 1>>
	     dec	word ptr curget
	    else$
	     mov	AX, cntget
	     mov	curget,AX
	    endif$
	   endif$
	  case	6 {
	   if$	<<<AX pos> b len>>
	    mov	AX, len
	    mov	pos, AX
	   else$
	    if$	<<<AX curget> b cntget>>
	     inc	word ptr curget
	    else$
	     mov	AX, 1
	     mov	curget,AX
	    endif$
	   endif$
	  case	7 {
	   mov	AX, 1
	   mov	curget,AX
	  case	8 {
	   mov	AX, cntget
	   mov	curget,AX
	  case	9 {
	   if$	<cs:isins e TRUE>
	    mov	SI, chedit
	    add	SI, pos
	    mov	DI, SI
	    dec	DI
	    mov	CX, len
	    sub	CX, pos
	    memcpy <* DI,* SI,CX>	; s[pos]<--s[pos+1]=""
	    mov	SI, chedit
	    add	SI, len
	    dec	SI
	   else$
	    mov	SI, chedit	; s[pos] = ' '
	    add	SI, pos
	    dec	SI
	   endif$
	   mov	AL, ' '
	   mov	[SI], AL
	   mov	cs:isdata, TRUE
	   mov	old_pos, 0
	  case	10 {
	   not	byte ptr cs:isins
	   and	byte ptr cs:isins, 00000001b
	  endcase
	 case	2 {
	  if$	<<<AX pos> a 1>>
	   if$	<cs:isins e TRUE>
	    mov	SI, chedit
	    add	SI, pos
	    dec	SI
	    mov	DI, SI
	    dec	DI
	    mov	CX, len
	    sub	CX, pos
	    inc	CX
	    memcpy	<* DI,* SI,CX>	; s[pos-1]<--s[pos]=""
	    mov	SI, chedit
	    add	SI, len
	    dec	SI
	   else$
	    mov	SI, chedit	; s[pos-1] = ' '
	    add	SI, pos
	    sub	SI, 2
	   endif$
	   mov	AL, ' '
	   mov	[SI], AL
	   dec	word ptr pos
	   mov	cs:isdata, TRUE
	   mov	old_pos, 0
	  endif$
	 case	3 {
	  mov	SI, pvalue
	  mov	BX, pformat
	  mov	AX, [BX]
	  switch AX,<'S%','C%','B%','W%','D%','F%','B$','W$'>
	  case 1
	   strcpy <* chedit,* SI>
	  case 2
	   memcpy <* chedit,* SI,len>
	  case 3
	   btos <[SI],* chedit,len>
	  case 4
	   wtos <[SI],* chedit,len>
	  case 5
	   dtos <[SI],* chedit,len>
	  case 6
	   ftos <[SI],* chedit,len>
	  case 7
	   btosh <[SI],* chedit>
	  case 8
	   wtosh <[SI],* chedit>
	  endcase
	  mov	old_pos, 0
	 case	4
	  if$	<<<AX curget> b cntget AND>,cs:key_mouse e 0>
	   inc	word ptr curget
	  else$
	   if$	<cs:key_mouse e 0>
	    mov	done, FALSE
	   endif$
	  endif$
	 case	5
	  mov	done, FALSE
	 endcase
	 if$	<<<AX old_curget> ne curget OR>,done e FALSE> {
	  mov	SI, pvalue
	  mov	BX, pformat
	  mov	AX, [BX]
	  switch AX,<'S%','C%','B%','W%','D%','F%','B$','W$'>
	  case	1
	   strcpy <* SI,* chedit>
	  case	2
	   memcpy <* SI,* chedit,len>
	  case	3
	   stob <* chedit>,<[SI]>
	  case	4
	   stow <* chedit>,<[SI]>
	  case	5
	   stod <* chedit>,<[SI]>
	  case	6
	   stof <* chedit>,<[SI]>
	  case	7
	   shtob <* chedit>,<[SI]>
	  case	8
	   shtow <* chedit>,<[SI]>
	  endcase
	  setcolor <cs:SayAttr>
	  sayxy	<xpos,ypos,* pvalue,* pformat>
	  freemem <* chedit>
	 endif$
	endwh }
	freemem	<* pntget>
	setcolor <old_color>
endf	<word	curget>
;
func	readredraw,,<SI>
	setcolor <cs:SayAttr>
	for	CX, 1, cntget
	 push	CX
	 mov	AX, curget
	 dec	AX
	 mindex SI, AX, SIZEREAD
	 add	SI, pntget
	 sayxy	<[SI],[SI]+1,* [SI]+2,* [SI]+4>
	 pop	CX
	endfor
endf
;
func	readmouse,,<SI,DI>,,public
	for	DI 1 cntget,,{
	 mov	DX, DI
	 dec	DX
	 mindex SI, SIZEREAD, DX
	 add	SI, pntget
	 mov	BX, [SI]+4
	 mov	AX, [BX]
	 add	BX, 2	; указ. на числовой парам. формата
	 switch AX,<'S%',<'C%','B%','W%','D%','F%'>,'B$','W$'>
	 case	1
	  strlen <* [SI]+2>,<AX>
	 case	2
	  stow <* BX>,<AX>
	 case	3
	  mov	AX, 2
	 case	4
	  mov	AX, 4
	 endcase
	 mov	CL, [SI]
	 mov	CH, [SI]+1
	 mov	BL, cs:ScrnMaxX
	 sub	BL, cs:ScrnMinX
	 mov	BH, cs:ScrnMaxY
	 sub	BH, cs:ScrnMinY
	 mov	DX, 1
	 while	<DX b AX>
	  if$	<CL e cs:mouse_X and,CH e cs:mouse_Y>
	   break
	  endif$
	  if$	<CL b BL>
	   inc	CL
	  else$
	   if$	<CH b BL>
	    inc CH
	   else$
	    mov CH, 0
	   endif$
	   mov CL, 0
	  endif$
	  inc	DX
	 endwh
	 if$	<CL e cs:mouse_X and,CH e cs:mouse_Y>
	  break
	 endif$
	endfor	}
	if$	<CL e cs:mouse_X and,CH e cs:mouse_Y>
	 mov	AX, DI
	else$
	 xor	AX, AX
	endif$
endf	<dword>

END
