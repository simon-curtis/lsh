printf 'text\0bin\nmatch\n' > b
grep match b
echo "rc=$?"
grep -a match b
grep -c match b
grep -I match b
echo "rc=$?"
grep --binary-files=text bin b | od -c | head -1
grep --binary-files=without-match match b
echo "rc=$?"
grep -l match b
