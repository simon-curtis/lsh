# needs: symlinks
mkdir d1 d2
ln -s d1 link
ln -sfn d2 link
readlink link
ln -sv d1 other
