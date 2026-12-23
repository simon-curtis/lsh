printf 'a\na\n' > file
uniq missing file
echo "rc=$?"
cat file
uniq file missing/out
echo "rc=$?"
uniq file out
cat out
