; ADIR.ASM
; 15.05.92
; äÆ≠ÓÂÆ¢ Ñ.ã.

.MODEL SMALL

include msystem.mac
include init.m
include sys.mac
include string.mac
include mmacros.mac
include dir.mac
include say.m
include window.m
include color.m

include adir.equ
include adir.mac

.CODE

BEGIN	START,100h,BEG,{

box1	db '€ﬂ€€€‹€€ ',0

BEG:
	cli
	mov	SP, size_com+size_stack
	sti
	open	<size_com+size_stack>
	_setdta	<@ sdta>
	getmem	<lenpath+1>,<p_path>
	getmem	<512*lendta>,<p_dir>
	argn	,<AX>
	if$	<AX ne 0>
	 argv	<1,* p_path>
	 strupr	<* p_path>
	else$
	 getdir	<* p_path>
	 strcat	<* p_path,* p_path,@ mould>
	endif$
	openwin	<14, 4,65,20,@ box1,cs:ExtaAttr>
	mov	done, TRUE
	while	<done e TRUE>
	 sayxy	< 2, 0,* p_path,@ f_s>
	 ffind
	 fsort
	 fchoise
	endwh
	closewin
	freemem	<* p_dir>
	freemem	<* p_path>
	close

END	START
