# &> and &>> send both streams, >&word does too
f() { echo out; echo err >&2; }
f &> a; f &>> a; cat a
f >& b; cat b
f &>/dev/null; echo $?
