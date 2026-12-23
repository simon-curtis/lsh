# needs: file-modes
printf 'one\n' > closed
chmod 0 closed
sed -i 's/one/two/' closed
echo "rc=$?"
chmod 640 closed
cat closed
sed -i 's/one/two/' closed
cat closed
stat -c %a closed
mkdir locked
printf 'one\n' > locked/file
chmod 555 locked
sed -i 's/one/two/' locked/file 2> /dev/null
echo "rc=$?"
chmod 755 locked
cat locked/file
ls locked
