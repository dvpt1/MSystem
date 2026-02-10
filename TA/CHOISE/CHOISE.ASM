; CHOISE.ASM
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

;	_UserFunc
$define	__DI	DI
mfunc	_DI,<byte mode,word InxCur>,<word>
;	_ProcPic
$define	__SI	SI
mfunc	_SI,<word InxCur,byte X1,byte ycur>
mfunc	choisedraw
mfunc	choiseUP
mfunc	choiseDN
mfunc	choiseHOME
mfunc	choiseEND
mfunc	choisePGUP
mfunc	choisePGDN
mfunc	choisemouse,,<word>

.CODE

;------ Выполняет оконное меню
func	choise,<byte X1,byte Y1,byte X2,byte Y2,word InxMin,word InxMax,near _ProcPic,near _UserFunc,word InxCur,byte Ycur>,<SI,DI>,4,public
	old_color	EQU	[BP]-1
	old_InxCur	EQU	[BP]-3
	old_Ycur	EQU	[BP]-4
	getcolor ,<old_color>
	if$	<<<AX InxMax> e 0>>		; if InxMax=0
	 mov	InxMin, AX			;  InxMin=0
	 mov	InxCur, AX			;  InxCur=0
	 mov	AL, Y1				;  Ycur=Y1
	 mov	Ycur, AL
	else$		  			; else
	 ; выравнивание текущего индекса
	 if$	<<<BX InxCur> b InxMin>>
	  mov	AX, InxMin
	  mov	InxCur, AX
	 endif$
	 if$	<BX a InxMax>
	  mov	AX, InxMax
	  mov	InxCur, AX
	 endif$
	 ; выравнивание текущей позиции курсора
	 if$	<<<BL Ycur> b Y1>>
	  mov	AL, Y1
	  mov	Ycur, AL
	 endif$
	 if$	<BL a Y2>
	  mov	AL, Y2
	  mov	Ycur, AL
	 endif$
	 ; выравнивание тек. позиции курсора относ. тек. индекса
	 mov	AX, InxCur	; if (Ycur-Y1) > (InxCur-InxMin)
	 sub	AX, InxMin
	 xor	DX, DX
	 mov	DL, Ycur
	 sub	DL, Y1
	 if$	<DX a AX>
	  add	AL, Y1
	  mov	Ycur, AL
	 endif$
	endif$					; endif
	mov	SI, _ProcPic
	mov	DI, _UserFunc
	choisedraw
	xor	AX, AX
	mov	word ptr old_InxCur, AX
	mov	word ptr cs:key_AL, AX
	cycle
	 if$	<<<AX InxMax> ne 0 and>,<<DX InxCur> ne old_InxCur>>
	  mov	old_InxCur, DX
	  mov	AL, Ycur
	  mov	old_Ycur, AL
	  mouse_off
	  setcolor <cs:GetAttr>
	  _SI	<InxCur,X1,Ycur>
	  mouse_on
	 endif$
	 if$	<DI ne NIL>
	  gotoxy	<X1,Ycur>
	  setcolor <old_color>
	  _DI	<0,InxCur>,<AX>
	  switch AX,<0,2,3>
	  case	1
	   break {
	  case	2
	   choisedraw
	   mov	word ptr old_InxCur, NULL
	   continue
	  case	3
	   mov	word ptr old_InxCur, NULL
	   continue
	  endcase
	 endif$
	 inkey
	 mov	AL, cs:key_mouse
	 switch AL,<1,2>
	 case	1 {
	  choisemouse ,<AX>
	  if$	<AX ne 0>
	   mov	InxCur, AX
	   mov	AL, cs:mouse_Y
	   mov	Ycur, AL
	   if$	<<<AX InxMax> ne 0 and>,<<DX InxCur> ne old_InxCur>>
	    mouse_off
	    setcolor <cs:SayAttr>
	    _SI	<old_InxCur,X1,old_Ycur>
	    mov	DX, InxCur
	    mov	old_InxCur, DX
	    mov	AL, Ycur
	    mov	old_Ycur, AL
	    setcolor <cs:GetAttr>
	    _SI	<InxCur,X1,Ycur>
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
	  _DI	<1,InxCur>,<AX>
	  switch AX,<0,2,3>
	  case	1
	   break {
	  case	2
	   choisedraw
	   mov	word ptr old_InxCur, NULL
	   continue }
	  case	3
	   mov	word ptr old_InxCur, NULL
	   continue }
	  endcase
	 endif$
	 mov	AL, cs:key_AL
	 switch	AL,<NULLKEY,<CRKEY,ESCKEY>> {
	 case	1 {
	  if$	<<<AX InxMax> ne 0>> {
	   mov	AH, cs:key_AH
	   switch AH,<<UPKEY,LEFTKEY>,<DOWNKEY,RIGHTKEY>,PGUPKEY,PGDNKEY,<HOMEKEY,CTRLPGUPKEY>,<ENDKEY,CTRLPGDNKEY>>
	   case	1
	    choiseUP
	   case	2
	    choiseDN
	   case	3
	    choisePGUP
	    if$	<nc>
	     continue }
	    endif$
	   case	4
	    choisePGDN
	    if$	<nc>
	     continue }
	    endif$
	   case	5
	    choiseHOME
	    if$	<nc>
	     continue }
	    endif$
	   case	6
	    choiseEND
	    if$	<nc>
	     continue }
	    endif$
	   endcase
	  endif$
	 case	2
	  break
	 endcase
	 if$	<<<AX InxMax> ne 0 and>,<<DX old_InxCur> ne InxCur>>
	  mouse_off
	  setcolor <cs:SayAttr>
	  _SI	<old_InxCur,X1,old_Ycur>
	  mouse_on
	 endif$
	continue }
	endcyc
	if$	<<<AX InxMax> ne 0>>
	 mouse_off
	 setcolor <cs:GetAttr>
	 _SI	<InxCur,X1,Ycur>
	 mouse_on
	endif$
	gotoxy	<X2,Ycur>
	setcolor <old_color>
endf	<word	InxCur>
;
func	choisedraw
	if$	<<<AX InxMax> ne 0>>
	 mouse_off
	 setcolor <cs:SayAttr>
	 clrbox <X1,Y1,X2,Y2>
	 xor	AX, AX
	 mov	AL, Ycur
	 sub	AL, Y1
	 mov	DX, InxCur
	 sub	DX, AX
	 xor	CX, CX
	 mov	CL, Y1
	 repeat
	  push	DX
	  push	CX
	  _SI	<DX,X1,CX>
	  pop	CX
	  pop	DX
	  inc	DX
	  inc	CL
	 until	<CL a Y2 or,DX a InxMax>
	 mouse_on
	endif$
endf
;
func	choiseUP
	if$	<<<AX InxCur> a InxMin>>
	 dec	word ptr InxCur
	 if$	<<<AL Ycur> a Y1>>
	  dec	byte ptr Ycur
	 else$
	  mouse_off
	  setcolor <cs:SayAttr>
	  _SI	<old_InxCur,X1,Ycur>
	  scroll <DOWN,1,X1,Y1,X2,Y2>
	  mouse_on
	 endif$
	endif$
endf
;
func	choiseDN
	if$	<<<AX InxCur> b InxMax>>
	 inc	word ptr InxCur
	 if$	<<<AL Ycur> b Y2>>
	  inc	byte ptr Ycur
	 else$
	  mouse_off
	  setcolor <cs:SayAttr>
	  _SI	<old_InxCur,X1,Ycur>
	  scroll <UP,1,X1,Y1,X2,Y2>
	  mouse_on
	 endif$
	endif$
endf
;
func	choisePGUP
	if$	<<<AX InxCur> a InxMin>>
	 xor	CX, CX
	 if$	<<<CL Ycur> e Y1>>	; if Ycur e Y1
	  mov	CL, Y2
	  sub	CL, Y1
	  sub	AX, InxMin
	  if$	<CX b AX>		; if (Y2-Y1) < (InxCur-InxMin)
	   sub	InxCur, CX		;  InxCur=InxCur-(Y2-Y1)
	  else$				; else
	   mov	CX, InxMin		;  InxCur=InxMin
	   mov	InxCur, CX
	  endif$			; endif
	  choisedraw
	  CLC_TRUE
	 else$				; else
	  mov	CL, Ycur		;  InxCur=InxCur-(Ycur-Y1)
	  sub	CL, Y1
	  sub	InxCur, CX
	  mov	CL, Y1			;  Ycur=Y1
	  mov	Ycur, CL
	  STC_FALSE
	 endif$				; endif
	endif$
endf
;
func	choisePGDN
	if$	<<InxCur b <AX InxMax>>>
	 xor	CX, CX
	 if$	<<<CL Ycur> e Y2>>
	  mov	CL, Y2
	  sub	CL, Y1
	  sub	AX, InxCur
	  if$	<CX b AX>		; if (Y2-Y1) < (InxMax-InxCur)
	   add	InxCur, CX		;  InxCur=InxCur+(Y2-Y1)
	  else$				; else
	   mov	CX, InxMax		;  InxCur=InxMax
	   mov	InxCur, CX
	   mov	CL, Y1	   		;  Ycur=Y1+(InxMax-InxCur)
	   add	CL, AL
	   mov	Ycur, CL
	  endif$			; endif
	  choisedraw
	  CLC_TRUE
	 else$
	  mov	CL, Y2			; if (Y2-Ycur) < (InxMax-InxCur)
	  sub	CL, Ycur
	  sub	AX, InxCur
	  if$	<CX b AX>
	   add	InxCur, CX		;  InxCur=InxCur+(Y2-Ycur)
	   mov	CL, Y2			;  Ycur=Y2
	   mov	Ycur, CL
	  else$				; else
	   mov	CL, Ycur		;  Ycur=Ycur+(InxMax-InxCur)
	   add	CL, AL
	   mov	Ycur, CL
	   mov	AX, InxMax		;  InxCur=InxMax
	   mov	InxCur, AX
	  endif$			; endif
	  STC_FALSE
	 endif$
	endif$
endf
;
func	choiseHOME
	if$	<<<AX InxCur> ne InxMin>>
	 sub	AX, InxMin	; if (Ycur-Y1) < (InxCur-InxMin)
	 xor	CX, CX
	 mov	CL, Ycur
	 sub	CL, Y1
	 mov	BX, InxMin
	 mov	InxCur, BX
	 mov	BL, Y1
	 mov	Ycur, BL
	 if$	<CX b AX>
	  choisedraw
	  CLC_TRUE
	 else$
	  STC_FALSE
	 endif$
	endif$
endf
;
func	choiseEND
	if$	<<InxCur ne <AX InxMax>>>
	 sub	AX, InxCur	; if (Y2-Ycur) < (InxMax-InxCur)
	 xor	CX, CX
	 mov	CL, Y2
	 sub	CL, Ycur
	 mov	BX, InxMax
	 mov	InxCur, BX
	 if$	<CX b AX>
	  mov	CL, Y2
	  mov	Ycur, CL
	  choisedraw
	  CLC_TRUE
	 else$
	  mov	CL, Ycur		;  Ycur=Ycur+(InxMax-InxCur)
	  add	CL, AL
	  mov	Ycur, CL
	  STC_FALSE
	 endif$
	endif$
endf
;
func	choisemouse
	if$	<<<BL cs:mouse_X> ae X1 and>,BL be X2 and,<<BH cs:mouse_Y> ae Y1 and>,BH be Y2>
 	 ; AX=(InxCur-(Ycur-Y1))+(cs:mouse_Y-Y1)
	 xor	BX, BX
	 mov	BL, Ycur
	 sub	BL, Y1
	 mov	AX, InxCur
	 sub	AX, BX
	 xor	CX, CX
	 mov	CL, cs:mouse_Y
	 sub	CL, Y1
	 add	AX, CX
	 if$	<no and,AX be InxMax>	; если не пеpеполнение и ...
	  exit	<word>
	 endif$
	endif$
endf	<word	0>

END
