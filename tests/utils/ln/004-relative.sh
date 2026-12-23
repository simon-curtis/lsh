# needs: symlinks
mkdir -p a/b c
touch a/b/t
ln -sr a/b/t c/link
readlink c/link
cat c/link
ln -sr a a/b/up
readlink a/b/up
