; 21.10.91
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include conio.mac
include sys.mac
;include mdos.mac

size_com=1000
size_stack=1000

.CODE

begin	START,100h,BEG,L
senv	db 'COMSPEC',0
pathcom db 24 dup(0)
sparm	db 11,'/C tasm.exe',0Dh,0
BEG:
	cli
	mov	SP, size_com+size_stack
	initsys
	initcon
;	mov	DX, CS
;	ModifyMemory	<4100,DX>
	farrelease <* CS,0 size_com+size_stack>
	getenv	<@ senv,@ pathcom>
;	cputs	<@ pathcom>
	command	<@ pathcom,@ sparm>
	if$	<c>
	mov	word ptr sparm, AX
	cputs	<@ sparm>
	endif$
	halt	<1>

end	START
