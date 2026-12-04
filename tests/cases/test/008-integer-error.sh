# a non-integer operand gives status 2
[ abc -eq 1 ] 2>/dev/null; echo $?
[ "" -eq 0 ] 2>/dev/null; echo $?
x=
[ $x -eq 1 ] 2>/dev/null; echo $?
[ 1 -eq 1 extra ] 2>/dev/null; echo $?
[ 1 2>/dev/null; echo $?
