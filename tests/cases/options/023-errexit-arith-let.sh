# set -e and a zero arithmetic result
set -e
x=0
x=$((x+0))
echo $x
((x++)) || true
echo $x
let x=0 || echo let-zero
((x))
echo not-reached
