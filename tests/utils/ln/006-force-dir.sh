# needs: symlinks
mkdir d
touch f
ln -s f d/f
ln -sf f d/f
readlink d/f
ln -s other d
ls d
ln -sfn other d
ls d
