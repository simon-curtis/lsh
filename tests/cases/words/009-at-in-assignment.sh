# $@ in an assignment joins with spaces
set -- a b 'c d'
IFS=:
x=$@
y="$@"
z=$*
w="$*"
printf '%s\n' "$x" "$y" "$z" "$w"
