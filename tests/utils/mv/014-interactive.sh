printf 'a\n' > a
printf 'b\n' > b
printf 'n\n' | mv -i a b
echo " rc=$?"
cat a b
mv -i a b < /dev/null
echo " rc=$?"
cat a b
printf 'yes\n' | mv -i a b
echo " rc=$?"
cat b
ls
printf 'c\n' > c
printf 'n\n' | mv -i -f c b
echo "rc=$?"
printf 'd\n' > d
mv -f -n d b
echo "rc=$?"
printf 'n\n' | mv -n -i d b
echo " rc=$?"
cat b d
mkdir into
printf 'old\n' > into/b
printf 'old\n' > into/d
printf 'n\ny\n' | mv -i b d into
echo " rc=$?"
cat into/b into/d
ls
