# a NUL escape in $'...' ends the string
x=$'ab\0cd'
echo "[$x] ${#x}"
printf '<%s>\n' pre$'x\000y'post
echo $'a\0'b
x=$'\0'; echo "${#x}"
