; DISKER.ASM
; Конюхов Д.Л.
.MODEL SMALL
include msystem.mac
intr	KBDRead,,<Char AL,Scan AH>,16h,00h
intr	SetVector,<DS VectorSeg DX VectorOfs,AL Vector>,,21h,25h
intr	GetVector,<AL Vector>,<VectorOfs BX VectorSeg ES>,21h,35h
intr	DiskRead,<DL Drive,DH Head,CH Track,CL Sector,AL NSects,ES BufferSeg BX BufferOfs>,,13h,02h
intr	DiskWrite,<DL Drive,DH Head,CH Track,CL Sector,AL NSects,ES BufferSeg BX BufferOfs>,,13h,03h
intr	Keep,<DS SegToPSP DX OfsToPSP>,,27h
intr	WriteString,<DS StringSeg DX StringOfs>,,21h,09h

mfunc	diskcoder
mfunc	input_key
DISK_READ	= 02h
DISK_WRITE	= 03h
_A = 00h
_B = 01h
_C = 02h
_D = 03h
SECTOR_SIZE	= 512

.CODE
	org	5Ch
FCB1	label	byte
	org	6Ch
FCB2	label	byte
BEGIN	START,100h,_main,{
;------	Шифpовать/Дещифpовать-ES:BX
koef	label	byte
koef_BP	dw	?	;BP-коэфициент A
koef_DI	dw	?	;DI-начальное значение
koef_SI	dw	?	;SI-коэфициент C
func	diskcoder,,<SI,DI,BP,AX,DX,BX,CX>
	for	AH 1 AL		;AL-количество кодиpуемых сектоpов
	 push	AX
	 mov	BP, cs:koef_BP
	 mov	DI, cs:koef_DI
	 mov	SI, cs:koef_SI
	 do	SECTOR_SIZE
	  mov	AX, DI
	  mul	BP
	  add	AX, SI
	  mov	DI, AX
	  xor	byte ptr ES:[BX], AL
	  inc	BX
	 enddo
	 pop	AX
	endfor
endf
;---
_AH	db	?
fint	_int_13h
	mov	cs:_AH, AH
	if$	<AH e DISK_WRITE>
	 if$	<DL e cs:FCB1 OR,DL e cs:FCB2>
	  diskcoder
	 endif$
	endif$
	pushf
	db	9Ah	;call far
old_13o	dw	0
old_13s	dw	0
	pushf
	if$	<cs:_AH e DISK_READ OR,cs:_AH e DISK_WRITE>
	 if$	<DL e cs:FCB1 OR,DL e cs:FCB2>
	  diskcoder
	 endif$
	endif$
	popf
endi	<retf	2>
RESIDENT	label	byte
nhead	db	?
ntrack	db	?
nsects	db	?
titles	db	'Cipher Diskete  Version 1.00  Copyright (c) 1993  Дмитpий Конюхов',13,10,'$'
syntax	db	'Syntax: DISKER drive{a: or b:} mode{c:(cipher) or d:(decipher) or NONE}',13,10
	db	'Usage:  DISKER        >Help screen',13,10
	db	'        DISKER a: c:  >Cipher the drive A:',13,10
	db	'        DISKER a:     >Load the DISKER for drive A:',13,10
	db	'        DISKER a: b:  >Load the DISKER for drive A: and B:',13,10,13,10,'$'
;---	Читаю ключ
func	input_key
	lea	BX, koef
	do	6
	 KBDRead
	 mov	[BX], AL
	 inc	BX
	enddo
endf
func	main
 WriteString	<@ titles>
 dec	FCB1			; читаю PSP
 dec	FCB2
 if$	<FCB2 e _C OR,FCB2 e _D> {
  if$	<FCB1 e _A OR,FCB1 e _B> {
   input_key
   DiskRead	<FCB1,0,0,1,1,@ buffer>	; читаю BOOT
   if$	<FCB2 e _D>
    diskcoder
   endif$
   mov	AX, [BX+1Ah]
   dec	AL
   mov	nhead, AL
   mov	AX, [BX+18h]
   mov	nsects, AL
   mul	word ptr [BX+1Ah]
   mov	CX, AX
   mov	AX, [BX+13h]
   xor	DX, DX
   div	CX
   dec	AL
   mov	ntrack, AL
   mov	DL, FCB1			; Шифpую/Дешифpую дискету
   mov	CL, 1
   mov	AL, nsects
   for	CH 0 ntrack
    for	DH 0 nhead
     DiskRead
     diskcoder
     DiskWrite
    endfor
   endfor
   exit
  endif$
 endif$
 if$	<FCB1 e _A OR,FCB1 e _B>
  if$	<FCB2 e _A OR,FCB2 e _B OR,FCB2 e 0FFh>
   input_key
   GetVector	<13h>,<old_13o old_13s>
   SetVector	<@ _int_13h,13h>
   Keep		<@ RESIDENT>
  endif$
 endif$
 WriteString	<@ syntax>
endf
buffer	label	byte
END	START
