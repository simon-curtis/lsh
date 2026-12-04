# a substitution captures function output and return status
f() { echo "arg=$1"; return 3; }
out=$(f hi); st=$?
echo "$out $st"
g() { echo out; echo err >&2; }
v=$(g 2>/dev/null); echo "[$v]"
v=$(g 2>&1); echo "$v"
