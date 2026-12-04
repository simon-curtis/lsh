# <> opens for reading and writing without truncating
printf 'abcdef\n' > f
exec 3<> f
read -r -n 2 x <&3
printf 'ZZ' >&3
exec 3>&-
echo "$x"; cat f
: <> created; [ -f created ] && echo made
