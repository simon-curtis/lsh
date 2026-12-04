# $'...' decodes C escapes
printf '%s\n' $'a\tb' $'c\nd' $'q\'q' $'dq\"dq' $'back\\slash'
x=$'\x41\102C'
echo "$x ${#x}"
y=$'\a\b\e\f\r\v'
echo "${#y}"
printf '[%s]\n' $'\cA' | tr '\001' 'S'
