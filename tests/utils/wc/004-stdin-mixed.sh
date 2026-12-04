printf 'abc\n' > f
printf 'xy\n' | wc f -
printf 'xy\n' | wc -l f -
mkdir d
wc d f
echo "rc=$?"
