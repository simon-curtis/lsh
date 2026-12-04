touch a
ls
touch -c b
ls
touch -d @1000000000 a
stat -c %Y a
touch -t 200102030405.06 a
stat -c %Y a
touch -r a c
stat -c %Y c
touch -m -d '2020-01-02 03:04:05' a
stat -c %Y a
touch nodir/x
echo "rc=$?"
