printf 'abc' > a
printf 'abcdef' > b
cmp a b 2>&1
echo "rc=$?"
cmp -s a b
echo "rc=$?"
cmp b a 2>&1
cmp -n 3 a b
echo "rc=$?"
