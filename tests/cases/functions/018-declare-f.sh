# declare -f and -F report whether a function exists
f() { :; }
declare -F f
declare -F nothing; echo $?
declare -f f > /dev/null; echo $?
type -t f
