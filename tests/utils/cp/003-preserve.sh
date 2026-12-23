printf 'x\n' > a
touch -d @1000000000 a
chmod 444 a
cp a b
stat -c %a b
cp -p a c
stat -c '%a %Y' c
cp -a a e
stat -c '%a %Y' e
