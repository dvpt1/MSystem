; 21.10.91
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include sys.mac
include io.mac
include conio.mac
include stov.mac

.CODE

begin	START,100h,BEG,L
han	dw ?
f	db 'prob.io',0
buf	db 1024 dup('1')
s	db 24 dup(0)
BEG:
	faccess	<@ f>,<han>
;	fseek	<han,0 512>
;	ftrunc	<han>
	fgoeof	<han>,<SI DI>
	fwrite	<han,@ buf,1024>
;	frecno	<han>,<SI DI>
	fsize	<han>,<SI DI>
	dtos	<DI SI,@ s,0>
	cputs	<@ s>
	fclose	<han>
	halt	<1>

end	START
