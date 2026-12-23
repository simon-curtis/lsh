printf 'data\n' > f
cp -l f hard
stat -c %h f
mkdir d
printf 'x\n' > d/x
cp -rl d d2 2>&1
stat -c %h d2/x
ls
