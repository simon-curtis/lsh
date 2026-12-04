printf 'same\n' > a
cp a b
cmp a b
echo "rc=$?"
cmp -l a b
echo "rc=$?"
cmp a a
echo "rc=$?"
