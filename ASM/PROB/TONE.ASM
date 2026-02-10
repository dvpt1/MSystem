.MODEL SMALL

include msystem.mac
include sys.mac
include sound.m

.CODE

BEGIN	START,100h

 sound	<1000,400>
 sound	<1500,400>
 sound	<2000,400>
 sound	<2500,400>
 sound	<3000,400>
 sound	<2500,400>
 sound	<2000,400>
 sound	<1500,400>
 sound	<1000,400>
 sound	< 500,500>

 halt	<0>
END	START
