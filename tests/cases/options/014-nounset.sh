# set -u makes an unset variable fatal
set -u
echo "[${x-}] [${x:-d}] [${x+s}] [$#]"
( echo $x ) 2>/dev/null; echo $?
( echo ${#x} ) 2>/dev/null; echo $?
( echo $1 ) 2>/dev/null; echo $?
( : $((x+1)) ) 2>/dev/null; echo $?
echo "[$@] [$*]"
exec 2>/dev/null
echo "$undefined"
echo not-reached
