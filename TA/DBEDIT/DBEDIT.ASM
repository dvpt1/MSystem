; DBEDIT.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mmacros.mac
include	conio.mac
include	mouse.mac
include	kbd.mac
include	scroll.m
include	key.m
include	color.m
include	rec.m

;	_UserFunc
$define	__DI	DI
mfunc	_DI,<byte mode,word RecCur>,<word>
;	_ProcPic
$define	__SI	SI
mfunc	_SI,<byte X1,byte ycur>
mfunc	dbeditdraw
mfunc	dbeditUP
mfunc	dbeditDN
mfunc	dbeditHOME
mfunc	dbeditEND
mfunc	dbeditPGUP
mfunc	dbeditPGDN
mfunc	dbeditmouse,,<word>

.CODE

;------ Редактиpует базу данных
func	dbedit,<near rec,byte X1,byte Y1,byte X2,byte Y2,near _ProcPic,near _UserFunc>,<SI,DI>,8,public
	old_color	EQU	byte ptr [BP]-1
	old_RecCur	EQU	word ptr [BP]-3
	old_Ycur	EQU	byte ptr [BP]-4
	RecCur		EQU	word ptr [BP]-6
	Ycur		EQU	byte ptr [BP]-7
	curY		EQU	byte ptr [BP]-8
	getcolor ,<old_color>
	mov	SI, _ProcPic
	mov	DI, _UserFunc
	mov	CL, Y1
	mov	curY, CL
	dbeditdraw
	xor	AX, AX
	mov	old_RecCur, AX
	mov	word ptr cs:key_AL, AX
	cycle
	 if$	<<<AX RecCur> ne 0 AND>, AX ne old_RecCur>
	  mov	old_RecCur, AX
	  mov	AL, Ycur
	  mov	old_Ycur, AL
	  mouse_off
	  recgoto <* rec,RecCur>
	  recload <* rec>
	  setcolor <cs:GetAttr>
	  _SI	<X1,Ycur>
	  mouse_on
	 endif$
	 if$	<DI ne NIL>
	  gotoxy	<X1,Ycur>
	  setcolor <old_color>
	  _DI	<0,RecCur>,<AX>
	  switch AX,<0,2,3>
	  case	1
	   break {
	  case	2
	   dbeditdraw
	   mov	old_RecCur, 0
	   continue
	  case	3
	   mov	old_RecCur, 0
	   continue {
	  endcase
	 endif$
	 inkey
	 mov	AL, cs:key_mouse
	 switch AL,<1,2> {
	 case	1 {
	  dbeditmouse ,<AX>
	  if$	<AX ne 0>
	   mov	RecCur, AX
	   mov	DL, cs:mouse_Y
	   mov	Ycur, DL
	   if$	<AX ne old_RecCur>
	    mouse_off
	    recgoto <* rec,old_RecCur>
	    recload <* rec>
	    setcolor <cs:SayAttr>
	    _SI	<X1,old_Ycur>
	    mov	DX, RecCur
	    mov	old_RecCur, DX
	    mov	AL, Ycur
	    mov	old_Ycur, AL
	    recgoto <* rec,RecCur>
	    recload <* rec>
	    setcolor <cs:GetAttr>
	    _SI	<X1,Ycur>
	    mouse_on
	   endif$
	   if$	<<<BL cs:key_press> ne 0>>
	    mov	word ptr cs:key_AL, CRKEY
	   endif$
	  endif$
	 case	2
	  if$	<<<BL cs:key_press> ne 0>>
	   mov	word ptr cs:key_AL, ESCKEY
	  endif$
	 endcase
	 if$	<DI ne NIL>
	  gotoxy	<X1,Ycur>
	  setcolor <old_color>
	  _DI	<1,RecCur>,<AX>
	  switch AX,<0,2,3>
	  case	1
	   break {
	  case	2
	   dbeditdraw
	   mov	old_RecCur, 0
	   continue }
	  case	3
	   mov	old_RecCur, 0
	   continue }
	  endcase
	 endif$
	 mov	AL, cs:key_AL
	 switch	AL,<NULLKEY,<CRKEY,ESCKEY>> {
	 case	1 {
	  if$	<<<AX RecCur> ne 0>> {
	   mov	AH, cs:key_AH
	   switch AH,<<UPKEY,LEFTKEY>,<DOWNKEY,RIGHTKEY>,PGUPKEY,PGDNKEY,<HOMEKEY,CTRLPGUPKEY>,<ENDKEY,CTRLPGDNKEY>>
	   case	1
	    dbeditUP
	   case	2
	    dbeditDN
	   case	3
	    dbeditPGUP
	   case	4
	    dbeditPGDN
	   case	5
	    dbeditHOME
	   case	6
	    dbeditEND
	   endcase
	   if$	<nc>
	    continue }
	   endif$
	  endif$
	 case	2
	  break
	 endcase
	 if$	<<<AX RecCur> ne 0 AND>,AX ne old_RecCur>
	  mouse_off
	  recgoto <* rec,old_RecCur>
	  recload <* rec>
	  setcolor <cs:SayAttr>
	  _SI	<X1,old_Ycur>
	  mouse_on
	 endif$
	continue }
	endcyc
	setcolor <old_color>
endf	<word	RecCur>
;
func	dbeditdraw
	mouse_off
	mov	RecCur, 0
	recbof	<* rec>,<AL>
	if$	<AL e TRUE>
	 clrbox	<X1,Y1,X2,Y2>
	 mouse_on
	 exit
	endif$
	receof	<* rec>,<AL>
	if$	<AL e TRUE>
	 clrbox	<X1,Y1,X2,Y2>
	 mouse_on
	 exit
	endif$
	recrecno	<* rec>,<RecCur>
	mov	CL, Ycur
	mov	curY, CL
	mov	AL, FALSE
	cycle
	 if$	<AL e TRUE or,<<CL curY> e Y1>>
	  break
	 endif$
	 recprev	<* rec>,<AL>
	 dec	curY
	continue
	endcyc
	if$	<AL e TRUE>
	 recgotop	<* rec>
	endif$
	mov	CL, Y1
	mov	curY, CL
	setcolor <cs:SayAttr>
	cycle
	 recload	<* rec>
	 _SI		<X1,curY>
	 recrecno	<* rec>,<AX>
	 if$	<AX e RecCur>
	  mov	CL, curY
	  mov	Ycur, CL
	 endif$
	 recnext	<* rec>,<AL>
	 if$	<AL e TRUE or,<<CL curY> e Y2>>
	  break
	 endif$
	 inc	curY
	continue
	endcyc
	if$	<<<CL curY> ne Y2>>
	 inc	curY
	 clrbox	<X1,curY,X2,Y2>
	endif$
	mouse_on
endf
;
func	dbeditUP
	recprev	<* rec>,<AL>
	if$	<AL ne TRUE>
	 recrecno	<* rec>,<RecCur>
	 if$	<<<CL Ycur> ne Y1>>
	  dec	Ycur
	  STC_FALSE
	 else$
	  mouse_off
	  recgoto <* rec,old_RecCur>
	  recload <* rec>
	  setcolor <cs:SayAttr>
	  _SI	<X1,Y1>
	  scroll <DOWN,1,X1,Y1,X2,Y2>
	  mouse_on
	  CLC_TRUE
	 endif$
	else$
	 recgoto <* rec,RecCur>
	 recload <* rec>
	 CLC_TRUE
	endif$
endf
;
func	dbeditDN
	recnext	<* rec>,<AL>
	if$	<AL ne TRUE>
	 recrecno	<* rec>,<RecCur>
	 if$	<<<CL Ycur> ne Y2>>
	  inc	Ycur
	  STC_FALSE
	 else$
	  mouse_off
	  recgoto <* rec,old_RecCur>
	  recload <* rec>
	  setcolor <cs:SayAttr>
	  _SI	<X1,Y2>
	  scroll <UP,1,X1,Y1,X2,Y2>
	  mouse_on
	  CLC_TRUE
	 endif$
	else$
	 recgoto <* rec,RecCur>
	 recload <* rec>
	 CLC_TRUE
	endif$
endf
;
func	dbeditPGUP
	mov	CL, Ycur
	mov	curY, CL
	cycle
	 recprev	<* rec>,<AL>
	 if$	<AL e TRUE or,<<CL curY> e Y1>>
	  break
	 endif$
	 dec	curY
	continue
	endcyc
	if$	<AL e TRUE>
	 recgotop	<* rec>,<AL>
	 mov	CL, curY
	 mov	Ycur, CL
	 recrecno	<* rec>,<RecCur>
	 STC_FALSE
	else$
	 mov	CL, Y2
	 mov	curY, CL
	 cycle
	  recprev	<* rec>,<AL>
	  if$	<AL e TRUE or,<<CL curY> e Y1>>
	   break
	  endif$
	  dec	curY
	 continue
	 endcyc
	 if$	<AL e TRUE>
	  recgotop	<* rec>
	 endif$
	 mov	CL, Y1
	 mov	curY, CL
	 mouse_off
	 setcolor <cs:SayAttr>
	 cycle
	  recload	<* rec>
	  _SI		<X1,curY>
	  if$	<<<CL curY> e Ycur>>
	   recrecno	<* rec>,<RecCur>
	  endif$
	  recnext	<* rec>,<AL>
	  if$	<AL e TRUE or,<<CL curY> e Y2>>
	   break
	  endif$
	  inc	curY
	 continue
	 endcyc
	 mouse_on
	 CLC_TRUE
	endif$
endf
;
func	dbeditPGDN
	mov	CL, Ycur
	mov	curY, CL
	cycle
	 recnext	<* rec>,<AL>
	 if$	<AL e TRUE or,<<CL curY> e Y2>>
	  break
	 endif$
	 inc	curY
	continue
	endcyc
	if$	<AL e TRUE>
	 recgobot	<* rec>,<AL>
	 mov	CL, curY
	 mov	Ycur, CL
	 recrecno	<* rec>,<RecCur>
	 STC_FALSE
	else$
	 mov	CL, Y1
	 mov	curY, CL
	 cycle
	  recnext	<* rec>,<AL>
	  if$	<AL e TRUE or,<<CL curY> e Y2>>
	   break
	  endif$
	  inc	curY
	 continue
	 endcyc
	 if$	<AL e TRUE>
	  recgobot	<* rec>
	 endif$
	 mov	CL, Y2
	 mov	curY, CL
	 mouse_off
	 setcolor <cs:SayAttr>
	 cycle
	  recload	<* rec>
	  _SI		<X1,curY>
	  if$	<<<CL curY> e Ycur>>
	   recrecno	<* rec>,<RecCur>
	  endif$
	  recprev	<* rec>,<AL>
	  if$	<AL e TRUE or,<<CL curY> e Y1>>
	   break
	  endif$
	  dec	curY
	 continue
	 endcyc
	 mouse_on
	 CLC_TRUE
	endif$
endf
;
func	dbeditHOME
	recgotop	<* rec>,<AL>
	mov	CL, Y1
	mov	Ycur, CL
	dbeditdraw
	CLC_TRUE
endf
;
func	dbeditEND
	recgobot	<* rec>,<AL>
	mov	CL, Y2
	mov	Ycur, CL
	dbeditdraw
	CLC_TRUE
endf
;
func	dbeditmouse
	if$	<<<BL cs:mouse_X> ae X1 and>,BL be X2 and,<<BH cs:mouse_Y> ae Y1 and>,BH be Y2> {
	 mov	CH, cs:mouse_Y
	 mov	CL, Ycur
	 mov	curY, CL
	 if$	<CH be CL>
	  cycle
	   recrecno	<* rec>,<AX>
	   if$	<<curY e <CH cs:mouse_Y>>>
	    exit	<word>
	   endif$
	   recprev	<* rec>,<AL>
	   if$	<AL e TRUE>
	    recgoto	<* rec,RecCur>
	    recload	<* rec>
	    exit	<word	0>
	   endif$
	   dec	curY
	  continue
	  endcyc
	 endif$
	 if$	<CH a CL>
	  cycle
	   inc	curY
	   recnext	<* rec>,<AL>
	   if$	<AL e TRUE>
	    recgoto	<* rec,RecCur>
	    recload	<* rec>
	    exit	<word	0>
	   endif$
	   recrecno	<* rec>,<AX>
	   if$	<<curY e <CH cs:mouse_Y>>>
	    exit	<word>
	   endif$
	  continue
	  endcyc
	 endif$
	endif$
endf	<word	0>

END
