{
shown() { :; }
declare -fr shown; declare -F; declare -f
unset -f shown; echo $?
unset shown; echo $?
shown() { echo; }; echo $?
declare +r -f shown; echo $?
readonly -f nope; echo $?
readonly -f
traced() { :; }
declare -ft traced; declare -Ft; declare +t -f traced; declare -F
declare -fx traced; declare -fp traced; declare -xF; export -nf traced; declare -xF
declare -pF traced
declare -fi traced; echo $?
declare -f traced=3; echo $?
declare -pf nope; echo $?
( set -a; exported() { :; }; declare -F exported; declare -xF )
} 2>&1 | sed 's/^[^ ]*: line [0-9]*: //'
