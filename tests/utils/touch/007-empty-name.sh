exec 2>&1
export LC_ALL=C
touch -d @1000000000 .
touch ''
echo "rc=$?"
touch -h ''
echo "rc=$?"
touch -c ''
echo "rc=$?"
touch -ch ''
echo "rc=$?"
touch -ch missing
echo "rc=$?"
stat -c %Y .
ls
