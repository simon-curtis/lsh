# $? holds the last status
true; echo $?
false; echo $?
(exit 42); echo $?
echo $?
false || true; echo $?
! true; echo $?
x=$(exit 5); echo $?
exit 9
