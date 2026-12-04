mkdir -p b1/dir
printf 'x\n' > b1/plain
chmod -x b1/plain
W=$(command -v which)
PATH=$PWD/b1 $W dir plain 2>/dev/null
echo "rc=$?"
$W
echo "rc=$?"
