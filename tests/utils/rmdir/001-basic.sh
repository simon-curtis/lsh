mkdir -p a/b/c d
rmdir d
ls
rmdir a
echo "rc=$?"
rmdir -p a/b/c
ls
rmdir nodir
echo "rc=$?"
mkdir -p e/f
touch e/f/g
rmdir --ignore-fail-on-non-empty e/f
echo "rc=$?"
