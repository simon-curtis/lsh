touch a b c
rm a
ls
rm nofile
echo "rc=$?"
rm -f nofile
echo "rc=$?"
mkdir d
rm d
echo "rc=$?"
rm -d d
ls
