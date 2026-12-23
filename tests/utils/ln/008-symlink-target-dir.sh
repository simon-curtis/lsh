# needs: symlinks
touch x y
mkdir d
ln -t d x y
ln -s -t d ../x z 2>&1
ls d
ln -sT x d 2>&1
echo "rc=$?"
ln -sv x lx
