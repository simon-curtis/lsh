exec 2>&1
export LC_ALL=C
for option in -p -v -pv; do
    mkdir "$option" ''
    echo "rc=$?"
done
mkdir ''
echo "rc=$?"
mkdir -p '' x/y
echo "rc=$?"
ls -R
