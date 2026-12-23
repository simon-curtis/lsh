printf 'a\n' > file
printf 'b\n' > other
cat file >> file
echo "rc=$?"
cat other file other >> file
echo "rc=$?"
cat file
cat < file >> file
echo "rc=$?"
cat file > file
echo "rc=$?"
wc -c < file
