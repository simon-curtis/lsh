printf 'a\nb\na\n' > f
grep -vc a f
grep -vn a f
grep -v -x -e a -e b f
echo "rc=$?"
