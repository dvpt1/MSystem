; NB.ASM
; 15.05.92
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include sys.mac
include conio.mac
include io.mac
include string.mac
include exta.mac
include mbios.mac
include kbd.mac

include nb.equ
include nb.mac

.CODE

	ORG	81h
n_file	label byte

BEGIN	START,100h,BEG,{

BEG:
	initsys
	release	<* sizecom,0>
	kbdread				; пароль
	mov	parole, AX
	codkey	<@ key,lrecno>		; тусовать
	mov	byte ptr START, 0E9h	; jmp near ptr
	mov	AX, offset NEWBEG
	mov	DX, offset START
	sub	AX, DX
	sub	AX, 0003h
	mov	word ptr START+1, AX
	comsave	<@ START,3>
	comsave	<@ parole,2>
	comsave	<@ key,lrecno*2>
	halt	<0>

func	_pic,<word InxCur,byte X,byte Y>,,,public
	recseek <handle,InxCur,lrecno>
	recload <handle,@ recno,lrecno>
	coder	<FALSE,@ recno,lrecno,@ key,lrecno>
	sayxy	<X,Y,@ pname,@ f_pname>
	say	<@ phone,@ f_phone>
endf

func	_fuser,<word InxCur,byte X1,byte Y1>,<SI,DI>,2,public
	retr	EQU	word ptr [BP]-2
	mov	retr, 2
	mov	AL, cs:mode
	switch	AL,<0,1> {
	case	1 {					; draw
	 setcolor <c_l>
	 sayxy	< 0, 0,@ box1,@ f_s>
	 recrecno <handle,lrecno>,<R_cur>
	 sayxy	<70, 0,@ R_cur,@ f_w5>
	 setcolor <c_m>
	 mov	DL, cs:ScrnMaxY
	 sub	DL, 2
	 sayxy	< 5,DX,@ fax,@ f_fax>
	 mov	DL, cs:ScrnMaxY
	 sub	DL, 2
	 sayxy	<45,DX,@ cod,@ f_cod>
	 mov	DL, cs:ScrnMaxY
	 sub	DL, 1
	 sayxy	< 5,DX,@ adres,@ f_adres>
	 mov	DL, cs:ScrnMaxY
	 sayxy	<10,DX,@ note,@ f_note>
	case	2 {
	 mov	AL, cs:key_AL
	 switch AL,<NULLKEY,SPACEKEY,CRKEY,ESCKEY> {
	 case	1 {
	  setcolor <c_l>
	  mov	AH, cs:key_AH
	  switch AH,<INSKEY,DELRKEY,F4KEY,F7KEY,F8KEY,F9KEY> {
	  case	1 {					; insert
	   sayxy < 0, 0,@ fr_ins,@ f_s>
	   kbdread
	   if$	<AL e CRKEY>
	    sayxy < 0, 0,@ w_ins,@ f_s>
	    memfill <' ',@ recno,lrecno>
	    recinsert <handle,@ recno,lrecno>
	   mov retr, 1
	   endif$
	  case	2 {					; delete
	   sayxy < 0, 0,@ fr_del,@ f_s>
	   kbdread
	   if$	<AL e CRKEY>
	    sayxy < 0, 0,@ w_del,@ f_s>
	    recdelete <handle,@ recno,lrecno>
	    memfill <' ',@ recno,lrecno>
	    mov retr, 1
	   endif$
	  case	3					; move
	   move	<InxCur>,<retr>
	  case	4 {					; locate
	   locate <InxCur,X1,Y1>,<retr>
	  case	5					; export
	   export <InxCur>
	  case	6					; import
	   import <InxCur>,<retr>
	  endcase
	  setcolor <c_m>
	 case	2 {					; mark
	  if$	<<<AX InxCur> e rmark>>
	   mov rmark, 0
	  else$
	   mov rmark, AX
	  endif$
	  mov	retr, 1
	 case	3 {					; input
	  if$	<<<AX InxCur> ne 0>> {
	   getxy <X1,Y1,@ pname,@ f_pname>
	   get	<@ phone,@ f_phone>
	   mov	DL, cs:ScrnMaxY
	   sub	DL, 2
	   getxy < 5,DX,@ fax,@ f_fax>
	   mov	DL, cs:ScrnMaxY
	   sub	DL, 2
	   getxy <45,DX,@ cod,@ f_cod>
	   mov	DL, cs:ScrnMaxY
	   sub	DL, 1
	   getxy < 5,DX,@ adres,@ f_adres>
	   mov	DL, cs:ScrnMaxY
	   getxy <10,DX,@ note,@ f_note>
	   read <1,* NIL>
	   if$	<cs:isdata e TRUE>
	    coder <TRUE,@ recno,lrecno,@ key,lrecno>
	    recsave <handle,@ recno,lrecno>
	   endif$
	  endif$
	  mov	retr, 4
	 case	4					; exit
	  setcolor <c_l>
	  sayxy < 0, 0,@ fr_exit,@ f_s>
	  kbdread
	  if$	<AL e CRKEY>
	   mov	done, FALSE
	   mov	retr, 1
	  endif$
	  setcolor <c_m>
	 endcase
	endcase
endf	<word retr>

NEWBEG:
	kbdread
	if$	<AX ne parole>
	 int	0
	endif$
	initsys
	release	<* sizecom,0>
	initcon
	setcolor <c_m>
	clrscr
	;
	setcolor <c_l>
	drawbox <cs:ScrnMinX,cs:ScrnMinY,cs:ScrnMaxX,cs:ScrnMinY,@ box1>
	sayxy	<35, 0,@ titl,@ f_s>
	setcolor <c_m>
	mov	CL, cs:ScrnMinY
	add	CL, 2
	drawbox <cs:ScrnMinX,CX,cs:ScrnMaxX,CX,@ box2>
	mov	DL, cs:ScrnMaxY
	sub	DL, 3
	drawbox <cs:ScrnMinX,DX,cs:ScrnMaxX,DX,@ box2>
	sayxy	< 0, 1,@ t_pname,@ f_s>
	sayxy	<50, 1,@ t_phone,@ f_s>
	mov	DL, cs:ScrnMaxY
	sub	DL, 2
	sayxy	< 0,DX,@ t_fax,@ f_s>
	mov	DL, cs:ScrnMaxY
	sub	DL, 2
	sayxy	<40,DX,@ t_cod,@ f_s>
	mov	DL, cs:ScrnMaxY
	sub	DL, 1
	sayxy	< 0,DX,@ t_adres,@ f_s>
	mov	DL, cs:ScrnMaxY
	sayxy	< 0,DX,@ t_note,@ f_s>
	;
	argn	,<AX>
	if$	<AX ne 0>
	 argv	<1,@ n_file>
	else$
	 strcpy	<@ n_file,@ nb_file>
	endif$
	faccess	<@ n_file>,<handle>
	if$	<c>
	 halt	<1>
	endif$
	mov	Y_cur, 0
	mov	done, TRUE
	while	<done e TRUE> {
	 reccount <handle,lrecno>,<rcount>
	 recrecno <handle,lrecno>,<R_cur>
	 setcolor <c_l>
	 sayxy	<60, 0,@ rcount,@ f_w5>
	 sayxy	<10, 0,@ rmark,@ f_w5>
	 setcolor <c_m>
	 mov	CL, cs:ScrnMinY
	 add	CL, 3
	 mov	DL, cs:ScrnMaxY
	 sub	DL, 4
	 choise	  <cs:ScrnMinX,CX,cs:ScrnMaxX,DX,1,rcount,@ cs:__pic,@ cs:__fuser,R_cur,Y_cur>
	 wherexy  ,<DL,Y_cur>
	endwh }
	fclose	<handle>
	setcolor <00000111b>
	clrscr
	halt	<0>

END	START
