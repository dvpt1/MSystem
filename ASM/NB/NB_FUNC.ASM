; NB_FUNC.ASM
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

func	_lcmp,,<SI,DI>
	coder	<FALSE,@ recno,lrecno,@ key,lrecno>
	lea	DI, recno
	mov	SI, p_loc
	mov	AX, l_loc
	mov	DL, FALSE
	mov	BX, lrecno
	sub	BX, AX
	add	BX, DI
	for	DI,DI,BX
	 memcmp <* SI,* DI,AX>
	 if$	<e>
	  mov	DL, TRUE
	  break
	 endif$
	endfor
	if$	<DL e TRUE>
	 CLC_TRUE
	else$
	 STC_FALSE
	endif$
endf


func	locate,<word InxCur,byte X1,byte Y1>,<SI,DI>,,public
	mov	DI, 2
	getmem	<lpath+1>,<SI>
	mov	byte ptr [SI], NULL
	mov	p_loc, SI
	cycle
	 sayxy < 0, 0,@ fr_loc,@ f_s>
	 strfill <' ',* SI,lpath>
	 getxy	<X1,Y1,* SI,@ f_s>
	 read	<1,* NIL>
	 strtran <* SI,* SI,' '>
	 mov	DL, [SI]
	 if$ <cs:key_AL e CRKEY and,DL ne NULL>
	  sayxy	< 0, 0,@ w_loc,@ f_s>
	  strlen <* SI>,<l_loc>
	  reclocate <handle,@ recno,lrecno,@ cs:__lcmp>
	  if$ <nc>
	   mov DI, 1
	   break
	  else$
	   recseek <handle,InxCur,lrecno>
	   sayxy < 0, 0,@ fr_found,@ f_s>
	   kbdread
	   if$ <AL e ESCKEY>
	    break
	   endif$
	  endif$
	 else$
	  break
	 endif$
	continue }
	endcyc
	freemem <* SI>
endf	<word	DI>


func	move,<word InxCur>,<SI,DI>,2,public
	retr	EQU	word ptr [BP]-2
	mov	retr, 2
	if$	<<<AX InxCur> ne 0 and>,<<CX rmark> ne 0 and>,CX be rcount and,<<DI InxCur> ne rmark>> {
	 sayxy < 0, 0,@ fr_move,@ f_s>
	 kbdread
	 if$ <AL e CRKEY> {
	  sayxy < 0, 0,@ w_move,@ f_s>
	  getmem <lrecno>,<SI>
	  recseek <handle,rmark,lrecno>
	  recload <handle,* SI,lrecno>
	  push	DI
	  push	SI
	  mov	SI, rmark
	  if$	<DI b SI>
	   inc	DI
	   for	SI,SI,DI,,,revers
	    mov	DX, SI
	    dec	DX
	    recseek <handle,DX,lrecno>
	    recload <handle,@ recno,lrecno>
	    recseek <handle,SI,lrecno>
	    recsave <handle,@ recno,lrecno>
	   endfor
	  else$
	   dec	DI
	   for	SI,SI,DI
	    mov	DX, SI
	    inc	DX
	    recseek <handle,DX,lrecno>
	    recload <handle,@ recno,lrecno>
	    recseek <handle,SI,lrecno>
	    recsave <handle,@ recno,lrecno>
	   endfor
	  endif$
	  pop	SI
	  pop	DI
	  recseek <handle,DI,lrecno>
	  recsave <handle,* SI,lrecno>
	  freemem <* SI>
	  mov	retr, 1
	 endif$
	endif$
endf	<word	retr>


END
