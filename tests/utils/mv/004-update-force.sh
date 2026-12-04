printf 'old\n' > a
printf 'new\n' > b
touch -d 2000-01-01 a
mv -u a b
cat b
touch -d 2030-01-01 a
mv -u a b
cat b
printf 'x\n' > c
printf 'y\n' > d
mv -f c d
cat d
ls
