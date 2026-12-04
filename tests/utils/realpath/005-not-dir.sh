touch file
realpath file/x
echo "rc=$?"
realpath -m file/x | sed "s|$PWD|PWD|"
realpath -e file/
echo "rc=$?"
