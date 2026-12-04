printf 'abc\n' > c1
printf 'abd\nx\n' > c2
printf 'ab' > c3
: > c4
cmp c1 c2
echo "rc=$?"
cmp c1 c1
echo "rc=$?"
cmp c1 c3
echo "rc=$?"
cmp c4 c1
echo "rc=$?"
cmp -s c1 c2
echo "rc=$?"
cmp -l c1 c2
echo "rc=$?"
cmp -b c1 c2
cmp c1 nofile
echo "rc=$?"
printf 'abc\n' | cmp - c1
echo "rc=$?"
cmp -n 2 c1 c2
echo "rc=$?"
printf 'a\nb\nc\n' > m1
printf 'a\nb\nd\n' > m2
cmp m1 m2
