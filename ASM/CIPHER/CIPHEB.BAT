tasm ciphelib
del ciphelib.lib
tlib ciphelib +ciphelib
tasm cipher
tlink /t /x cipher,,,ciphelib
