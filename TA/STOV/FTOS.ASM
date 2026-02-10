; FTOS.ASM
; 09.11.93
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include float.mac
include SAY.M

mfunc	ftoch,<qword fchar>,<byte>

.CODE
func	ftoch,<qword fchar>
	cmpf	fchar, cs:val0		;if (fchar == 0) return '0';
	if$	<e>
	 exit	<byte	'0'>
	endif$
	cmpf	fchar, cs:val1		;if (fchar == 1) return '1';
	if$	<e>
	 exit	<byte	'1'>
	endif$
	cmpf	fchar, cs:val2		;if (fchar == 2) return '2';
	if$	<e>
	 exit	<byte	'2'>
	endif$
	cmpf	fchar, cs:val3		;if (fchar == 3) return '3';
	if$	<e>
	 exit	<byte	'3'>
	endif$
	cmpf	fchar, cs:val4		;if (fchar == 4) return '4';
	if$	<e>
	 exit	<byte	'4'>
	endif$
	cmpf	fchar, cs:val5		;if (fchar == 5) return '5';
	if$	<e>
	 exit	<byte	'5'>
	endif$
	cmpf	fchar, cs:val6		;if (fchar == 6) return '6';
	if$	<e>
	 exit	<byte	'6'>
	endif$
	cmpf	fchar, cs:val7		;if (fchar == 7) return '7';
	if$	<e>
	 exit	<byte	'7'>
	endif$
	cmpf	fchar, cs:val8		;if (fchar == 8) return '8';
	if$	<e>
	 exit	<byte	'8'>
	endif$
	cmpf	fchar, cs:val9		;if (fchar == 9) return '9';
	if$	<e>
	 exit	<byte	'9'>
	endif$
endf	<byte	'0'>

val0	dq	0.0
val1	dq	1.0
val2	dq	2.0
val3	dq	3.0
val4	dq	4.0
val5	dq	5.0
val6	dq	6.0
val7	dq	7.0
val8	dq	8.0
val9	dq	9.0
val10	dq	10.0
val	dq	0.0
val005	dq	0.005

;------	Преобразует float в string
func	ftos,<qword valf,near string,word radxs>,<SI,DI>,18,public
	radx	EQU	[BP]-2
	delc	EQU	[BP]-10
	zelc	EQU	[BP]-18
	mov	SI, string		;j=1;
	if$	<<<AX radxs> ne 0>>	;if (radxs != 0)
	 mov	AX, word ptr radxs	; radx=radxs;
	 mov	word ptr radx, AX	;
	else$				;
	 mov	word ptr radx, 12	; radx=12;
	endif$				;
	absf	valf, zelc		;zelc=floor(fabs(valf));
	intf01	zelc, zelc		;
	mov	BX, word ptr radx	;j=radix;
	mov	byte ptr [SI+BX], 0	;s[j]=0;
	dec	BX			;
	cmpf	zelc, cs:val0		;if (zelc != 0)
	if$	<ne> {			;
	 mov	DX, BX			;znac=j;
	 for	CX 1 radx,,{		;for (i=1;i<=radx;i++) {
	  divf	zelc, cs:val10, delc	;delc=zelc/10;
	  intf01 delc, zelc		;zelc=floor(delc);
	  subf	delc, zelc, delc	;delc=(delc-zelc)*10;
	  mulf	delc, cs:val10, delc	;
	  intf00 delc, delc		;delc=floor00(delc);
	  ftoch	<delc>,<[SI+BX]>	;s[j]=ftoch(delc)
	  dec	BX			;j--;
	  cmpf	delc, cs:val0		;if (delc != 0) znac=j;
	  if$	<ne>			;
	   mov	DX, BX			;
	  endif$			;
	 endfor	}			;		
	 mov	BX, DX			;j=znac;
	 if$	<BX ne 0FFFFh>		;if (j != 0) {
	  cmpf	valf, cs:val0		;if (valf < 0)
	  if$	<b>			;
	   mov	byte ptr [SI+BX], '-'	;s[j]=45;
	   dec	BX			;j--;
	  endif$			;
	 endif$				;
	else$				;
	 mov	byte ptr [SI+BX], '0'	;s[j]=0;
	 dec	BX			;j--;
	endif$				;
	if$ <BX ne 0FFFFh AND,BX ne 0> { ;if (j != 0 & j != 1) {
	 mov	DI, string		;i=1;
	 dec	DI			;i--;
	 repeat				;{
	  inc	BX			; j++;
	  inc	DI			; i++;
	  mov	AL, [SI+BX]		; s[i]=s[j];
	  mov	[DI], AL		;
	 until	<AL e NULL>		;until (s[j] e 0) }
	 sub	DI, SI			;j=i;
	 mov	BX, DI			;
	 absf	valf, zelc		;delc=fabs(valf)-floor(fabs(valf));
	 absf	valf, delc		;
	 intf01	delc, delc		;
	 subf	zelc, delc, delc	;
	 cmpf	delc, cs:val0		;if (delc != 0) {
	 if$	<ne> {			;
	  mov	DX, BX			;znac=j;
	  mov	byte ptr [SI+BX], '.'	;s[j]=46;
	  inc	BX			;j++;
	  mov	AX, word ptr radx	;radx=radx-j;
	  sub	AX, BX			;
	  mov	word ptr radx, AX	;
	  for	CX 1 radx,,{		;for (i=1;i<=radx;i++) {
	   mulf	delc, cs:val10, delc	;delc=delc*10;
	   intf01 delc, zelc		;zelc=floor(delc);
	   subf	delc, zelc, delc	;delc=delc-zelc;
	   ftoch <zelc>,<[SI+BX]>	;s[j]=ftoch(zelc)
	   addf	delc, cs:val005, cs:val	;if ((delc+0.05) >= 1.0)
	   cmpf	cs:val, cs:val1		;
	   if$	<ae>			;{
	    inc	byte ptr [SI+BX]	;s[j]++
	    equf cs:val0, delc		;delc=0.0
	   endif$			;}
	   inc	BX			;j++;
	   cmpf	zelc, cs:val0		;if (zelc != 0) znac=j;
	   if$	<ne>			;
	    mov	DX, BX			;
	   endif$			;
	  endfor	}			;
	  mov	BX, DX			;j=znac;
	 endif$				;
	 mov	byte ptr [SI+BX], 0	;s[j]=0;
	endif$				;
	if$	<<<AX radxs> ne 0>>	;if (radxs != 0) {
	 if$	<BX b radxs>		;if (j < radxs) {
	  for	CX radxs 0,,,revers	;for (i=radxs; i>=1; i--) {
	   if$	<BX ne 0FFFFh>		;if (j != 0) {
	    mov	AL, [SI+BX]		;s[i]=s[j];
	    mov	DI, SI			;
	    add	DI, CX			;
	    mov	[DI], AL		;
	    dec	BX			;j--;
	   else$			;
	    mov	DI, SI			;
	    add	DI, CX			;
	    mov	byte ptr [DI], ' '	;s[i]=32;
	   endif$			;
	  endfor			;
	 endif$				;
	endif$				;
endf

END
