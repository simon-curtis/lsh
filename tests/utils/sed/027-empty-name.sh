exec 2>&1
export LC_ALL=C
mkdir box
cd box
mkdir d
echo one > a
sed p ''  2> /dev/null
echo "rc=$?"
sed -i p ''
echo "rc=$?"
sed -i.bak p ''
echo "rc=$?"
sed -i p d a
echo "rc=$?"
for script in 'r ' R 'w ' W 's/a/b/w'; do
    sed "$script" a
    echo "rc=$?"
done
cat a
ls -A .. .
