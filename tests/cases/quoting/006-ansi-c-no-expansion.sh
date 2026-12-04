# $'...' does not expand variables and is literal inside double quotes
x=1
echo $'$x `no` $(no)'
echo "$'a\nb'"
v="${x:+$'p'}"
echo "$v"
echo $'unknown \q \z'
