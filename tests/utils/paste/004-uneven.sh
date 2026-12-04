printf '1\n2\n3\n4\n' > a
printf 'x\n' > b
: > e
paste a b e
paste e a
paste -s e a
paste -z <(printf 'p\0q\0') <(printf 'r\0') | tr '\0' '\n'
paste nofile a
echo "rc=$?"
