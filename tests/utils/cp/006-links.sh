printf 'data\n' > f
cp -l f hard
stat -c %h f
cp -s "$PWD/f" soft
readlink soft | sed "s|$PWD|PWD|"
mkdir d
cp -rl d d2 2>&1
ls
