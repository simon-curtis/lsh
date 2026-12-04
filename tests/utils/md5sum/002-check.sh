printf 'one\n' > x
printf 'two\n' > y
sha256sum x y > sums
sha256sum -c sums
echo "rc=$?"
printf 'changed\n' > y
sha256sum -c sums
echo "rc=$?"
sha256sum --quiet -c sums
echo "rc=$?"
sha256sum --status -c sums
echo "rc=$?"
md5sum -b x
