# exit statuses wrap modulo 256
(exit 255); echo $?
(exit 256); echo $?
(exit 511); echo $?
(exit -1); echo $?
(exit abc) 2>/dev/null; echo $?
exit 260
