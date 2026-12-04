# command -v for functions, builtins, keywords and missing names
f() { :; }
command -v f
command -v echo
command -v while
command -v no_such_zz; echo $?
command -v cat >/dev/null && echo have-cat
command -v f echo no_such_zz; echo $?
