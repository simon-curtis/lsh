printf 'data\n' > a
cp a b
cat b
mkdir d
cp a b d
ls d
cp a
echo "rc=$?"
cp nofile x
echo "rc=$?"
cp a a
echo "rc=$?"
cp a b c
echo "rc=$?"
