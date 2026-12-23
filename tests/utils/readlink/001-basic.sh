# needs: symlinks
mkdir -p a/b
touch a/b/f
ln -s a/b/f l1
ln -s l1 l2
readlink l2
readlink -f l2 | sed "s|^$PWD|PWD|"
readlink -e l2 | sed "s|^$PWD|PWD|"
readlink a/b/f
echo "rc=$?"
readlink -f a/b/../b/./f | sed "s|^$PWD|PWD|"
readlink -f a/missing | sed "s|^$PWD|PWD|"
readlink -f a/missing/deeper
echo "rc=$?"
readlink -m a/missing/deeper | sed "s|^$PWD|PWD|"
readlink -e a/missing
echo "rc=$?"
readlink -n l1; echo
