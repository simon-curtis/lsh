# positional parameters are per call
f() { echo "$# $1 $2"; }
set -- outer1 outer2 outer3
f 'a b' c
f
echo "$# $1"
g() { shift; set -- "$@" z; echo "$*"; }
g x y
echo "$*"
