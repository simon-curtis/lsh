# needs: symlinks
mkdir -p a/b
touch a/b/f
ln -s a/b link
realpath link/f | sed "s|^$PWD|PWD|"
realpath -s link/f | sed "s|^$PWD|PWD|"
realpath --relative-to=a link/f
