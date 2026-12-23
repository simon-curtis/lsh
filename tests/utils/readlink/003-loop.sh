# needs: symlinks
ln -s b a
ln -s a b
readlink a
readlink -f a
echo "rc=$?"
readlink -m a | sed "s|^$PWD|PWD|"
echo "rc=$?"
