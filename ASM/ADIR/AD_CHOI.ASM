; AD_CHOI.ASM
; 15.05.92
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include sys.mac
include conio.mac
include string.mac
include stov.mac
include mmacros.mac
include dir.mac
include kbd.mac
include choise.m
include key.m
include say.m

include adir.mac
include adir.equ

.CODE

private	<byte	f_d10	<<'%D10',0>>>
private	<byte	f_dt	<<'#D',0>>>
private	<byte	f_tm	<<'#T',0>>>

t_spac	db '  ',0
t_dir	db ' < D I R >',0

Icur	dw	1
Ycur	db	1

func	_pic,<word InxCur,byte X,byte Y>,<SI>
	mov	AX, InxCur
	dec	AX
	mindex	SI, AX, lendta
	add	SI, p_dir
	sayxy	<X,Y,@ t_spac,@ f_s>
	say	<@ [SI]+09h,@ f_s>
	say	<@ t_spac,@ f_s>
	test	byte ptr [SI], DIRECTORY
	if$	<ne>
	 say	<@ t_dir,@ f_s>
	else$
	 say	<@ [SI]+05h,@ f_d10>
	endif$
	say	<@ t_spac,@ f_s>
	say	<@ [SI]+03h,@ f_dt>
	say	<@ t_spac,@ f_s>
	say	<@ [SI]+01h,@ f_tm>
	say	<@ t_spac,@ f_s>
endf

func	_user,<byte mode,word InxCur>,,2,public
	retr	EQU	word ptr [BP]-2
	mov	retr, 1
	if$	<<<AH mode> e 1>>
	 mov	AL, cs:key_AL
	 switch AL,<NULLKEY,CRKEY,ESCKEY>
	 case	1
;	  mov	AH, cs:key_AH
;	  switch AH,<INSKEY,DELRKEY,F4KEY,F7KEY,F8KEY,F9KEY> {
;	  case	1
;	  endcase
	 case	2				; enter
	  mov	retr, 3
	 case	3				; escape
	  mov	done, FALSE
	  mov	retr, 0
	 endcase
	endif$
endf	<word retr>

func	fchoise,,,,public
	mov	CL, cs:ScrnMinY
	add	CL, 3
	mov	DL, cs:ScrnMaxY
	sub	DL, 4
	choise	< 1,1,50,15,1,count,@ cs:__pic,@ cs:__user,Icur,Ycur>,<Icur>
	wherexy	,<,Ycur>
endf

END
