mkdir -p a/b
touch a/b/f
ln -s a/b link
realpath link/f | sed "s|^$PWD|PWD|"
realpath -s link/f | sed "s|^$PWD|PWD|"
realpath a/../a/b | sed "s|^$PWD|PWD|"
realpath missing | sed "s|^$PWD|PWD|"
realpath missing/x
echo "rc=$?"
realpath -m missing/x/../y | sed "s|^$PWD|PWD|"
realpath -e missing
echo "rc=$?"
realpath --relative-to=a a/b/f
realpath --relative-to=a/b a
realpath / /tmp/..
