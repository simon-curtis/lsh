printf 'new\n' > a
printf 'old\n' > b
cp -n a b
cat b
chmod 444 b
cp a b
echo "rc=$?"
cat b
cp -f a b
cat b
