exec 2>&1
export LC_ALL=C
echo one > a
sort -o '' a
echo "rc=$?"
sort '' a 2> /dev/null
echo "rc=$?"
