# an invalid number prints what it can and fails
printf '%d\n' abc 2>/dev/null; echo $?
printf '%d\n' 12xy 2>/dev/null; echo $?
printf '%d %d\n' 1 '' 2>/dev/null; echo $?
printf "[%d]\n" 1x2 2>/dev/null
