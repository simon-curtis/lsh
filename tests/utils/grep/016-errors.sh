grep
echo "rc=$?"
grep -E 'a(' /dev/null
echo "rc=$?"
grep '\(' /dev/null
echo "rc=$?"
grep -Q x /dev/null
echo "rc=$?"
