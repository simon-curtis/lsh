# 2> and 2>> capture stderr only
f() { echo out; echo err >&2; }
f 2> e
f 2>> e
cat e
