# needs: symlinks
mkdir -p d/e
ln -s e d/le
ln -s ../d d/e/up
readlink -f d/le/up/le | sed "s|^$PWD|PWD|"
readlink -e d/le/up | sed "s|^$PWD|PWD|"
readlink -m d/x/../le | sed "s|^$PWD|PWD|"
readlink -z d/le | od -c
readlink -q -e nope
echo "rc=$?"
readlink -v nope 2>&1
echo "rc=$?"
