exec 2>&1
export LC_ALL=C
echo one > a
paste '' 2> /dev/null
echo "rc=$?"
paste a '' 2> /dev/null
echo "rc=$?"
