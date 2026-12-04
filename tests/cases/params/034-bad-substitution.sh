# a bad substitution is a failure
x=1
( echo ${x!bad} ) 2>/dev/null
[ $? -ne 0 ] && echo bad
echo after
