# let evaluates each argument and returns the status of the last
let a=2+3 'b = a * 2' c=b-1
echo $? $a $b $c
let 'd=0'; echo $?
let d++ ; echo $? $d
let "e = 1 << 3" f=0
echo $? $e
