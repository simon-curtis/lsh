# needs: file-modes
printf 'x\n' > a
chmod 660 a
cp a b
stat -c %a b
cp -p a c
stat -c %a c
cp -a a e
stat -c %a e
