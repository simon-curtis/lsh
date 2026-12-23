# needs: symlinks
mkdir -p x/y
ln -s ../x x/y/back
readlink -f x/y/back/y/back | sed "s|$PWD|PWD|"
readlink -m ./x/../x/./y | sed "s|$PWD|PWD|"
