f() { local -a v+=3; declare -p v; }; v=tmp f
f() { local v+=(3); declare -p v; }; v=tmp f
f() { local -A v+=([k]=3); declare -p v; }; v=tmp f
f() { local v; echo "$v"; }; v=tmp f
