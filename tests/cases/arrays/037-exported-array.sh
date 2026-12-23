export name=1; name=(1 2); env | grep ^name
declare -p name
export scalar=1
f() { local -a scalar=(4); env | grep ^scalar; }; f
f() { local +x scalar=2; env | grep ^scalar; }; f
f() { local scalar=3; env | grep ^scalar; }; f
