mkdir -p a/b/c
rmdir -v -p a/b/c
ls
mkdir -p x/y
touch x/z
rmdir -p x/y
echo "rc=$?"
ls x
rmdir -p --ignore-fail-on-non-empty x/../x 2>&1
