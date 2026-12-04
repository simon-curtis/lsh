# set -u allows empty values and special parameters
set -u
e=
a=(1)
declare -A m
echo "[$e] ${a[0]} $? ${#@}"
set -- p
echo $1
( echo ${a[5]} ) 2>/dev/null; echo $?
( echo ${m[k]} ) 2>/dev/null; echo $?
echo "[${m[k]-dflt}]"
