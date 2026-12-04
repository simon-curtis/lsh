# adjacent quoted and unquoted pieces form one word
v=mid
printf '<%s>\n' pre"$v"'post' "a"'b'c\ d ""'' x""y
set -- "" '' a''
echo $#
