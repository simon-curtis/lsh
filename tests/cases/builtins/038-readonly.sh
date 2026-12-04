# assigning to a readonly variable fails
readonly r=1
( r=2 ) 2>/dev/null; echo $?
( unset r ) 2>/dev/null; echo $?
( declare r=3 ) 2>/dev/null; echo $?
echo $r
( for r in a; do :; done ) 2>/dev/null; echo $?
export r; env | grep '^r='
