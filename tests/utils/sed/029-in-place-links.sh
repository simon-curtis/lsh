# needs: symlinks
printf 'one\n' > target
ln -s target link
sed -i 's/one/two/' link
cat link target
[ -L link ] || echo 'a file'
ln -sf target link
sed -i --follow-symlinks 's/one/two/' link
cat link target
[ -L link ] && echo 'a link'
printf 'old\n' > first
ln first second
sed -i 's/old/new/' first
cat first second
ln -s nowhere dangling
sed -i 's/a/b/' dangling
echo "rc=$?"
ls
