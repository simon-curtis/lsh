# test and [ behave the same
test 1 -lt 2 && echo t
[ 1 -lt 2 ] && echo b
type -t test [
test x = y || echo ne
