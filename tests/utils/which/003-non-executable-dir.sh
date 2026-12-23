mkdir -p b1/dir
W=$(command -v which)
PATH=$PWD/b1 $W dir 2>/dev/null
echo "rc=$?"
$W
echo "rc=$?"
