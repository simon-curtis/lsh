printf 'a\n' > a
mv a b
ls
cat b
mkdir d
mv b d
ls d
mv nofile x
echo "rc=$?"
touch c e
mv c e d
ls d
mv d d/sub
echo "rc=$?"
