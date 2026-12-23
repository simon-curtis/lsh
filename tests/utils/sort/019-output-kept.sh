printf 'b\na\n' > file
sort -c -o file file
echo "rc=$?"
cat file
sort -o file missing
echo "rc=$?"
sort -o file file missing
echo "rc=$?"
cat file
ln file other
sort -o file file
echo "rc=$?"
cat file other
sort -o missing/out file
echo "rc=$?"
