# needs: symlinks
mkdir -p a
ln -s a l
readlink -f l/ | sed "s|$PWD|PWD|"
readlink -f l/. | sed "s|$PWD|PWD|"
readlink -e l/x
echo "rc=$?"
