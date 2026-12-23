# needs: symlinks
printf 'kept\n' > file
ln -s file link
mv link file
echo "rc=$?"
readlink file || cat file
printf 'one\n' > one
printf 'two\n' > two
ln -s two pointer
mv one pointer
echo "rc=$?"
cat pointer two
ln -s nowhere dangling
printf 'three\n' > three
mv three dangling
echo "rc=$?"
cat dangling
ls
