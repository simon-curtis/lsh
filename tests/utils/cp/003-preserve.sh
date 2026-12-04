printf 'x\n' > a
chmod 640 a
touch -d @1000000000 a
cp a b
stat -c %a b
cp -p a c
stat -c '%a %Y' c
cp -a a e
stat -c '%a %Y' e
