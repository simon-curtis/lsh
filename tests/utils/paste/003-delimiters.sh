printf '1\n2\n' > a
printf 'x\ny\n' > b
paste -d '\\' a b
paste -d '\0' a b
paste -d '' a b 2>&1
paste -d 'ab' a b a
paste -s -d ':' a b
