exec 2>&1
export LC_ALL=C
mkdir d
touch a
for option in -e -m -s -E; do
    realpath "$option" ''
    echo "rc=$?"
done
realpath -q ''
echo "rc=$?"
realpath a '' d | sed 's|.*/||'
realpath --relative-to='' a
echo "rc=$?"
realpath --relative-base='' a
echo "rc=$?"
realpath --relative-to=d --relative-base='' a
echo "rc=$?"
realpath --relative-to=d a
