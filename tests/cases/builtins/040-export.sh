# export makes variables visible to children
a=1; export b=2 c
env | grep -c '^a='
printenv b
printenv c; echo $?
c=3; printenv c
export -n b; printenv b; echo "$? $b"
d=4 printenv d; printenv d; echo $?
export a; a=changed; printenv a
set -a; auto=yes; set +a; printenv auto
