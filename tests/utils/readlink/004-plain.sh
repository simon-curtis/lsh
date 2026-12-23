# needs: symlinks
mkdir d
ln -s d ld
ln -s nonexist dangling
readlink ld
readlink dangling
readlink d
echo "rc=$?"
readlink ld dangling
