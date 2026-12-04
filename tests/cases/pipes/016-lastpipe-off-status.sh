# the last stage cannot exit or cd the parent
mkdir d
d=$PWD
true | cd d
[ "$PWD" = "$d" ] && echo unmoved
echo 1 2 | read -r a b
echo "[${a-unset}]"
true | exit 9
