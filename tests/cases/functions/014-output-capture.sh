# returning strings through stdout or a named variable
get() { printf '%s\n' "a  b"; }
v=$(get); echo "$v"
set_var() { printf -v "$1" '%s' "value for $1"; }
set_var out; echo "$out"
ref() { local -n r=$1; r=viaref; }
ref other; echo "$other"
