printf 'a\n' > x
printf 'b\n' > y
mkdir t
cp -t t x y
ls t
cp -v x z
mkdir u
cp -T x u
echo "rc=$?"
