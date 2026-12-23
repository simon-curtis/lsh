mkdir -p a/b
touch a/b/f
readlink a/b/f
echo "rc=$?"
readlink a
echo "rc=$?"
readlink -f a/b/../b/./f | sed "s|^$PWD|PWD|"
readlink -e a/b/f | sed "s|^$PWD|PWD|"
readlink -f a/missing | sed "s|^$PWD|PWD|"
readlink -f a/missing/deeper
echo "rc=$?"
readlink -m a/missing/deeper | sed "s|^$PWD|PWD|"
readlink -m a/x/../b | sed "s|^$PWD|PWD|"
readlink -e a/missing
echo "rc=$?"
readlink -q -e nope
echo "rc=$?"
readlink -v nope 2>&1
echo "rc=$?"
