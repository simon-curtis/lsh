printf 'hit\n' > a
printf 'miss\n' > b
printf 'hit again\n' > c
grep hit a b c
grep -h hit a c
grep -H hit a
grep -l hit a b c
grep -L hit a b c
grep -c hit a b c
grep hit nofile a
echo "rc=$?"
grep -s hit nofile
echo "rc=$?"
grep -q hit a nofile
echo "rc=$?"
