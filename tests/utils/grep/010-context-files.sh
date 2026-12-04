printf 'x\n1\n2\nx\n' > a
printf '3\nx\n' > b
grep -A1 x a b
grep -B1 -h x a b
