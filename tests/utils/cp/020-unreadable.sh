# needs: file-modes
printf 'secret\n' > closed
printf 'kept\n' > file
chmod 0 closed
cp closed file
echo "rc=$?"
cp -f closed file
echo "rc=$?"
cp -a closed file
echo "rc=$?"
cat file
printf 'locked\n' > locked
chmod 444 locked
cp file locked
echo "rc=$?"
cat locked
cp -f file locked
echo "rc=$?"
cat locked
