code	segment byte public
	assume cs:code,ds:code
	org 100h
flpt	proc far
start:
	jmp short initialize
flpt	endp
int_13h	proc far
	cmp ah,77h
	jne chkptmode
	mov byte ptr cs:ptmode,bl
	mov ah,78h
	ret 2
int_13h	endp
ptmode	db 0
chkptmode:
	cmp dl,80h
	jae old_int13h
	cmp byte ptr cs:ptmode,'N'
	je old_int13h
	cmp byte ptr cs:ptmode,'W'
	jne set_errstat
	cmp ah,2
	jbe old_int13h
set_errstat:
	stc
	mov ah,80h
	ret 2
old_int13h:
	db 0EAh
offst	dw 0
segmnt	dw 0
initialize:
	mov bl,ds:[5Dh]
	and bl,11011111b
	mov switch,bl
	cmp bl,'W'
	mov dx,offset wpt_mes
	je chkint13h
	cmp bl,'R'
	mov dx,offset rwpt_mes
	je chkint13h
	cmp bl,'N'
	mov dx,offset rwen_mes
	je chkint13h
	mov ah,9
	mov dx,offset illsynt_mes
	int 21h
	int 20h
chkint13h:
	mov ah,9
	int 21h
	xor dx,dx
	mov ah,77h
	int 13h
	cmp ah,78h
	jne setnewint13h
	mov ah,9
	mov dx,offset ptld_mes
	int 21h
	int 20h
setnewint13h:
	mov ax,3513h
	int 21h
	mov offst,bx
	mov segmnt,es
	mov ax,2513h
	mov dx,offset int_13h
	int 21h
	mov ah,9
	mov dx,offset inst_mes
	int 21h
	mov bl,switch
	xor dx,dx
	mov ah,77h
	int 13h
	mov dx,offset initialize
	int 27h
switch  db 0
inst_mes db 'FloppyProtect is now installed.',0Dh,0Ah,'$'
ptld_mes db 'FloppyProtect was already loaded.',0Dh,0Ah,'$'
wpt_mes  db 'The floppy drive is write prohibited.',0Dh,0Ah,'$'
rwpt_mes db 'The floppy drive is read and write prohibited.',0Dh,0Ah,'$'
rwen_mes db 'The floppy drive is read and write enabled.',0Dh,0Ah,'$'
illsynt_mes	db 'Syntax: FLPT /[w,r,n]',0Dh,0Ah
		db '/w = write protect',0Dh,0Ah
		db '/r = read and write protect',0Dh,0Ah
		db '/n = no protection',0Dh,0Ah,'$'
code	ends
	end start
