printf 'abc\n' > f
md5sum f > sums
printf 'nonsense line\n' >> sums
md5sum -c sums
echo "rc=$?"
md5sum -c --strict sums
echo "rc=$?"
md5sum f > ok
printf '%s  missing\n' 0123456789abcdef0123456789abcdef >> ok
md5sum -c ok 2>&1
echo "rc=$?"
md5sum -c --ignore-missing ok
echo "rc=$?"
