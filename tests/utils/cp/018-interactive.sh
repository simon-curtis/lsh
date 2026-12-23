printf 'a\n' > a
printf 'b\n' > b
printf 'n\n' | cp -i a b
echo " rc=$?"
cat b
cp -i a b < /dev/null
echo " rc=$?"
cat b
printf 'y\n' | cp -i a b
echo " rc=$?"
cat b
printf 'c\n' > c
printf 'n\n' | cp -n -i c b
echo " rc=$?"
printf 'y\n' | cp -i -n c b
echo "rc=$?"
printf 'n\n' | cp -f -i c b
echo " rc=$?"
cat b
mkdir -p from/sub to/from/sub
printf 'new\n' > from/sub/one
printf 'new\n' > from/sub/two
printf 'old\n' > to/from/sub/one
printf 'y\n' | cp -ri from to
echo " rc=$?"
cat to/from/sub/one to/from/sub/two
