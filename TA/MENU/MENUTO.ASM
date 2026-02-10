; MENUTO.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mmacros.mac
include	sys.mac
include	conio.mac
include	mouse.mac
include string.mac
include	kbd.mac
include	key.m
include	color.m
include	menu.e

;	_UserFunc
$define	__DI	DI
mfunc	_DI,<byte mode,word opzi,near pntmenu>,<word>
mfunc	menuredraw
mfunc	menu_on,<AX iopzi>
mfunc	menu_off,<AX iopzi>
mfunc	menuchar,,<word>
mfunc	menumouse,,<word>

.CODE

common	<word	CountMenu 0,word PointerMenu NIL>	; Количество и указатель на MENU

;------ Интерактивный выбор элемента списка меню
func	menuto,<word opzi,near _UserFunc>,<SI,DI>,7,public
	cntprmt		EQU	[BP]-2	; Количество
	pntprmt		EQU	[BP]-4	; Указатель
	old_color	EQU	[BP]-5
	old_opzi	EQU	[BP]-7
	if$	<<<CX cs:CountMenu> e NULL>>
	  exit
	endif$
	getcolor ,<old_color>
	mov	cntprmt, CX
	if$	<<opzi b <AX 1>>>
	  mov	opzi, AX
	endif$
	if$	<opzi a CX>
	  mov	opzi, CX
	endif$
	mov	AX, cs:PointerMenu
	mov	pntprmt, AX
	mov	cs:CountMenu, NULL
	mov	cs:PointerMenu, NIL
	mov	AX, SIZEMENU
	mul	CX
	release	<* pntprmt,AX>
	mov	DI, _UserFunc
	xor	AX, AX
	mov	word ptr cs:key_AL, AX
	mov	old_opzi, AX
	cycle
	 if$	<<<AX opzi> ne old_opzi>>
	  mov	old_opzi, AX
	  mouse_off
	  menu_on	<opzi>
	  mouse_on
	 endif$
	 if$	<DI ne NIL>
	  setcolor <old_color>
	  _DI	<0,opzi,* pntprmt>,<AX>
	  switch AX,<0,2,3>
	  case	1
	   break {
	  case	2
	   menuredraw
	   mov	word ptr old_opzi, 0
	   continue {
	  case	3
	   mov	word ptr old_opzi, 0
	   continue {
	  endcase
	 endif$
	 inkey
	 mov	AL, cs:key_mouse
	 switch AL,<1,2>
	 case	1
	  menumouse	,<AX>
	  if$	<AX ne 0>
	   mov	opzi, AX
	   if$	<<<AX opzi> ne old_opzi>>
	    mouse_off
	    menu_off	<old_opzi>
	    mov	AX, opzi
	    mov	old_opzi, AX
	    menu_on	<AX>
	    mouse_on
	   endif$
	   if$	<<<BL cs:key_press> ne 0>>
	    mov	AX, opzi
	    dec	AX
	    mindex	BX, AX, SIZEMENU
	    add	BX, pntprmt
	    if$	<<<AL [BX]+5> e TRUE>>
	     mov word ptr cs:key_AL, CRKEY
	    endif$
	   endif$
	  endif$
	 case	2
	  if$	<<<BL cs:key_press> ne 0>>
	   mov	word ptr cs:key_AL, ESCKEY
	  endif$
	 endcase
	 if$	<DI ne NIL>
	  setcolor <old_color>
	  _DI	<1,opzi,* pntprmt>,<AX>
	  switch AX,<0,2,3>
	  case	1
	   break {
	  case	2
	   menuredraw
	   mov	word ptr old_opzi, 0
	   continue {
	  case	3
	   mov	word ptr old_opzi, 0
	   continue {
	  endcase
	 endif$
	 mov	AL, cs:key_AL
	 switch	AL,<NULLKEY,CRKEY,ESCKEY>,{
	  menuchar <* pntprmt,cntprmt>,<AX>
	  if$	<AX ne 0>
	   mov	opzi, AX
	   break {
	  endif$
	 case	1 {
	  mov	AH, cs:key_AH
	  switch AH,<<UPKEY,LEFTKEY>,<DOWNKEY,RIGHTKEY>,<HOMEKEY,PGUPKEY>,<ENDKEY,PGDNKEY>>
	  case	1
	   if$	<<<AX opzi> a 1>>
	    dec	word ptr opzi
	   else$
	    mov	AX, cntprmt
	    mov	opzi, AX
	   endif$
	  case	2
	   if$	<<<AX opzi> b cntprmt>>
	    inc	word ptr opzi
	   else$
	    mov	AX, 1
	    mov	opzi, AX
	   endif$
	  case	3
	   mov	AX, 1
	   mov	opzi, AX
	  case	4
	   mov	AX, cntprmt
	   mov	opzi, AX
	  endcase
	 case	2
	  mov	AX, opzi
	  dec	AX
	  mindex	BX, AX, SIZEMENU
	  add	BX, pntprmt
	  if$	<<<AL [BX]+5> e TRUE>>
	   break
	  endif$
	 case	3
	  break
	 endcase
	 if$	<<<AX old_opzi> ne opzi>>
	  mouse_off
	  menu_off	<old_opzi>
	  mouse_on
	 endif$
	continue }
	endcyc
	if$	<<<AX opzi> ne old_opzi>>
	 mouse_off
	 menu_off	<old_opzi>
	 menu_on	<opzi>
	 mouse_on
	endif$
	freemem	<* pntprmt>
	setcolor <old_color>
endf	<word	opzi>
;
func	menu_on,<AX iopzi>
	dec	AX
	mindex	SI, AX, SIZEMENU
	add	SI, pntprmt
	gotoxy	<[SI],[SI]+1>
	setcolor <cs:GetAttr>
	if$	<<<AL [SI]+5> e TRUE>>
	 cputp	<* [SI]+2,cs:HotAttr>
	else$
	 cputp	<* [SI]+2,cs:GetAttr>
	endif$
endf
;
func	menu_off,<AX iopzi>
	dec	AX
	mindex	SI, AX, SIZEMENU
	add	SI, pntprmt
	gotoxy	<[SI],[SI]+1>
	if$	<<<AL [SI]+5> e TRUE>>
	 setcolor <cs:SayAttr>
	 cputp	<* [SI]+2,cs:HotAttr>
	else$
	 setcolor <cs:NotAttr>
	 cputp	<* [SI]+2,cs:NotAttr>
	endif$
endf
;
func	menuredraw,,<DI>
	mouse_off
	for	DI, 1, cntprmt
	 menu_off	<DI>
	endfor
	mouse_on
endf
;------ Гоpячая клавиша
func	menuchar,,<SI>
	chrupr <cs:key_AL>,<BL>
	for	CX 1 cntprmt
	 mov	DX, CX
	 dec	DX
	 mindex SI, SIZEMENU, DX
	 add	SI, pntprmt
	 if$	<<<AH [SI]+5> e TRUE and>,<<AL [SI]+4> e BL>>
	  break
	 endif$
	endfor
	if$	<AH e TRUE and,AL e BL>
	 mov	AX, CX
	else$
	 xor	AX, AX
	endif$
endf	<word>
;------ "Мышь"
func	menumouse,,<SI,DI>
	for	BX 1 cntprmt
	 mov	DX, BX
	 dec	DX
	 mindex SI, SIZEMENU, DX
	 add	SI, pntprmt
	 mov	CL, [SI]
	 mov	CH, [SI]+1
	 mov	DI, [SI]+2
	 mov	DL, cs:ScrnMaxX
	 sub	DL, cs:ScrnMinX
	 mov	DH, cs:ScrnMaxY
	 sub	DH, cs:ScrnMinY
	 if$	<<<AL [DI]> ne 0>>
	  cycle
	   inc	DI
	   if$	<<<AL [DI]> e 0>>
	    break
	   endif$
	   if$	<AL ne 255>
	    if$	<CL e cs:mouse_X and,CH e cs:mouse_Y>
	     break
	    endif$
	    if$	<CL b DL>
	     inc	CL
	    else$
	     if$	<CH b DH>
	      inc CH
	     else$
	      mov CH, 0
	     endif$
	     mov CL, 0
	    endif$
	   endif$
	  continue
	  endcyc
	 endif$
	 if$	<CL e cs:mouse_X and,CH e cs:mouse_Y>
	  break
	 endif$
	endfor
	if$	<CL e cs:mouse_X and,CH e cs:mouse_Y>
	 mov	AX, BX
	else$
	 xor	AX, AX
	endif$
endf	<word>

END
