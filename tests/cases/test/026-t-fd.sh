# -t is false when the descriptor is not a terminal
[ -t 0 ]; echo $?
[ -t 1 ]; echo $?
[[ -t 2 ]] 2>/dev/null; echo $?
test -t 9; echo $?
