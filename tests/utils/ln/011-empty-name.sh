# needs: symlinks
exec 2>&1
export LC_ALL=C
mkdir d
echo one > a
echo two > b
ln -t '' a b
echo "rc=$?"
ln -s -t '' a b
echo "rc=$?"
ln -t a b
echo "rc=$?"
ln a b ''
echo "rc=$?"
ln '' x
echo "rc=$?"
ln -s '' x
echo "rc=$?"
ln -sr '' x
echo "rc=$?"
ln -sf '' a
echo "rc=$?"
ln -s a ''
echo "rc=$?"
ln -sf a ''
echo "rc=$?"
ln -f missing a
echo "rc=$?"
cat a b
ls -R
