exec 2>&1
export LC_ALL=C
readlink ''
echo "rc=$?"
for option in -v -vf -ve -vm; do
    readlink "$option" ''
    echo "rc=$?"
done
readlink -v 'no such'
