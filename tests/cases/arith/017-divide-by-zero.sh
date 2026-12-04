# division and remainder by zero fail
( echo $((1/0)) ) 2>/dev/null
echo $?
( echo $((1%0)) ) 2>/dev/null
echo $?
((1/0)) 2>/dev/null
echo $?
let x=5/0 2>/dev/null
echo $? "[$x]"
