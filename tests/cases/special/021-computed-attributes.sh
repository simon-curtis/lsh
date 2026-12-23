{
export RANDOM; env | grep -c '^RANDOM=[0-9]'
readonly RANDOM; (RANDOM=4; echo no); echo $?
unset RANDOM; echo $?; RANDOM=5 true; declare -p RANDOM | sed 's/".*//'
export SECONDS LINENO; env | grep -c -E '^(SECONDS|LINENO)=[0-9]'; export -n SECONDS; env | grep -c ^SECONDS=
declare -l BASHPID; declare -p BASHPID | sed 's/".*//'
declare -r EPOCHSECONDS; (EPOCHSECONDS=3; echo no); echo $?
unset LINENO; LINENO=7; echo "$LINENO"
unset BASH_ARGC; echo $?
f() { local SECONDS=x; echo "$SECONDS"; }; f
} 2>&1 | sed 's/^[^ ]*: line [0-9]*: //'
