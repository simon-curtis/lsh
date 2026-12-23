exec 2>&1
export LC_ALL=C
mkdir d
echo one > a
echo two > b
cp -t '' a b
echo "rc=$?"
cp --target-directory= a b
echo "rc=$?"
cp a b ''
echo "rc=$?"
cp a b missing
echo "rc=$?"
cp a d b
echo "rc=$?"
cp -t missing a
echo "rc=$?"
cp -t a b
echo "rc=$?"
cp '' x
echo "rc=$?"
cp a ''
echo "rc=$?"
cp -T a b d
echo "rc=$?"
cat a b
ls -R
