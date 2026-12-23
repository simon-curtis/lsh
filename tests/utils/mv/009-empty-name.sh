exec 2>&1
export LC_ALL=C
mkdir d
echo one > a
echo two > b
mv -t '' a b
echo "rc=$?"
mv --target-directory= a b
echo "rc=$?"
mv a b ''
echo "rc=$?"
mv a b missing
echo "rc=$?"
mv -t a b
echo "rc=$?"
mv '' x
echo "rc=$?"
cat a b
ls -R
