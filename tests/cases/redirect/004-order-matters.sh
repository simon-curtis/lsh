# 2>&1 >file differs from >file 2>&1
f() { echo out; echo err >&2; }
x=$(f 2>&1 >a); echo "x=$x a=$(cat a)"
f >b 2>&1; cat b
y=$(f 2>/dev/null >&2); echo "y=[$y]"
