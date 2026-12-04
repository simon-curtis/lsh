# |& pipes stderr too
f() { echo out; echo err >&2; }
f |& sort
f 2>/dev/null | sort
f |& wc -l | tr -d ' '
