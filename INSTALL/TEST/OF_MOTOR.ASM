.MODEL SMALL

include msystem.mac
include diskete.m

size_com = 10000+256
len_stack= 15000

.CODE
BEGIN	START,100h,_main

func	main
	diskmotor	<1,FALSE>
endf
END	START
