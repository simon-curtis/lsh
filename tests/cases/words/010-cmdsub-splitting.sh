# unquoted command substitution is split, quoted is not
printf '<%s>\n' $(printf 'a b\nc\td\n')
printf '<%s>\n' "$(printf 'a b\nc\td\n\n')"
n=0
for w in $(printf ' 1  2  3 '); do n=$((n+w)); done
echo $n
