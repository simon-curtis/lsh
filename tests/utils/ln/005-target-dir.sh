touch x y
mkdir d
ln -t d x y
ls d
stat -c %h x y
ln -t d x 2>&1
echo "rc=$?"
