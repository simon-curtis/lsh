# 08 and a digit outside the base are errors
( echo $((08)) ) 2>/dev/null
echo $?
( echo $((2#12)) ) 2>/dev/null
echo $?
m=09
( echo $((m+1)) ) 2>/dev/null
echo $? $((10#$m+1))
