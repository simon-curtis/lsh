# a subshell inherits unexported variables and functions
v=plain
f() { echo "f sees $v"; }
( f; echo $v )
a=(1 2); ( echo ${a[1]} )
set -- p q; ( echo $# $2 )
