# unset IFS behaves like the default
IFS=,
x='a,b c'
printf '<%s>\n' $x
unset IFS
printf '<%s>\n' $x
set -- p q
echo "$*"
