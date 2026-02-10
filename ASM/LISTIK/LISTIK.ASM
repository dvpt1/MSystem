; 18.03.92
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include sys.mac
include conio.mac
include string.mac
include mbios.mac
include mdos.mac
include kbd.mac
include exta.mac

sizecom=7000+256
xmin=20
ymin=2
xmax=60
ymax=22
xlen=xmax-xmin+1
ylen=ymax-ymin+1
sizelis=(xlen*ylen)*2
cm	= (GREEN shl 4) + WHITE

.CODE

begin	START,100h,BEG,{

box	db	'┌─┐│┘─└│ ',0

BEG:
	initsys
	KBDRead				; пароль
	mov	BX,offset parole
	mov	[BX], AX
	cipkey	<@ key,sizelis>		; тусовать
	mov	CX, sizelis/2		; заполнить ' ',color
	LoadAddress ES,DS,DI,<offset lis>
	mov	AX, cm*100h+20h
	rep	stosw
	cipher	<FALSE,@ lis,sizelis,@ key,sizelis>
	mov	byte ptr START, 0E9h	; jmp near ptr
	mov	AX, offset NEWBEG
	mov	DX, offset START
	sub	AX, DX
	sub	AX, 0003h
	mov	word ptr START+1, AX
	pathexec <* 81h>		; сохранить
	OpenFile <1,* 81h>,<BX>
	WriteFile <BX,3,@ START>
	mov	DX,offset lis
	sub	DX, 256
	SeekFile <0,BX,0,DX>
	WriteFile <BX,sizelis+2*sizelis+2,@ lis>
	CloseFile <BX>
	Quit

lis	db	sizelis	dup(0)
parole	dw	0
key	dw	sizelis dup(0)
curx	db	xmin
cury	db	ymin

NEWBEG:

	KBDRead
	if$	<AX ne parole>
		int	0
	endif$
	initsys
	initcon
	savescr	<xmin-1,ymin-1,xmax+3,ymax+2,* sizecom>
	setcolor <cm>
	drawtenj <xmin+1,ymin+2,xmax+3,ymax+2>
	drawbox	<xmin-1,ymin-1,xmax+1,ymax+1,@ box>
	cipher	<TRUE,@ lis,sizelis,@ key,sizelis>
	restscr	<xmin,ymin,xmax,ymax,@ lis>
	cycle
		PutCursorXY	<curx,cury,cs:ScrnPage>
		KBDRead	,<AL,AH>
		switch	AL,<NULLKEY,ESCKEY,CRKEY,DELLKEY> {
			PutCharAttr	<AL,cs:ScrnAttr,1,cs:ScrnPage>
			goto	@M1 {
		case	1 {
			switch	AH,<LEFTKEY,RIGHTKEY,UPKEY,DOWNKEY,HOMEKEY,ENDKEY,PGUPKEY,PGDNKEY,INSKEY,DELRKEY> {
			case	1 {
				if$	<curx a xmin>
					dec	curx
				else$
					if$	<cury a ymin>
						dec	cury
					else$
						mov	cury, ymax
					endif$
					mov	curx, xmax
				endif$
			case	2 {
			@M1:
				if$	<curx b xmax>
					inc	curx
				else$
					if$	<cury b ymax>
						inc	cury
					else$
						mov	cury, ymin
					endif$
					mov	curx, xmin
				endif$
			case	3 {
				if$	<cury a ymin>
					dec	cury
				else$
					mov	cury, ymax
				endif$
			case	4
			@M2:
				if$	<cury b ymax>
					inc	cury
				else$
					mov	cury, ymin
				endif$
			case	5
				mov	curx, xmin
			case	6
				mov	curx, xmax
			case	7
				mov	cury, ymin
			case	8
				mov	cury, ymax
			case	9
				ScrollDN	<1,cs:ScrnAttr,xmin,cury,xmax,ymax>
			case	10
				ScrollUP	<1,cs:ScrnAttr,xmin,cury,xmax,ymax>
			endcase
		case	2
			break
		case	3
			mov	curx, xmin
			goto	@M2
		case	4
			if$	<curx a xmin>
				dec	curx
			else$
				if$	<cury a ymin>
					dec	cury
				else$
					mov	cury, ymax
				endif$
				mov	curx, xmax
			endif$
			PutCursorXY	<curx,cury,cs:ScrnPage>
			PutCharAttr	<' ',cs:ScrnAttr,1,cs:ScrnPage>
		endcase
	continue }
	endcyc
	savescr	<xmin,ymin,xmax,ymax,@ lis>
	cipher	<FALSE,@ lis,sizelis,@ key,sizelis>
	restscr	<xmin-1,ymin-1,xmax+3,ymax+2,* sizecom>
	pathexec <* 81h>
	OpenFile <1,* 81h>,<BX>
	mov	DX,offset lis
	sub	DX, 256
	SeekFile <0,BX,0,DX>
	WriteFile <BX,sizelis,@ lis>
	CloseFile <BX>
	Quit

end	START
