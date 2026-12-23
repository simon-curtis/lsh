printf 'new\n' > new
printf 'old\n' > old
chmod 444 old
mv -f new old
echo "rc=$?"
cat old
printf 'one\n' > edited
chmod 444 edited
sed -i 's/one/two/' edited
echo "rc=$?"
cat edited
[ -w edited ] || echo 'read-only'
printf 'kept\n' > kept
chmod 444 kept
ln -f old kept
echo "rc=$?"
cat kept
ls
