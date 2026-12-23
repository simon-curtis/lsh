# needs: symlinks
printf 'target\n' > t
ln -s t l
readlink l
cat l
ln -s t l
echo "rc=$?"
ln -sf t l
readlink l
mkdir d
ln -s ../t d/
readlink d/t
cat d/t
ln -s /nonexistent dangling
readlink dangling | sed 's|^/[a-z]/|/|'
