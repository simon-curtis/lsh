# a malformed expression fails
( echo $((1 +)) ) 2>/dev/null
echo $?
((2 3)) 2>/dev/null
echo $?
( echo $((1 = 2)) ) 2>/dev/null
echo $?
echo $(()) $(( ))
