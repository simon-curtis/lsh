shopt -s nullglob extglob; echo "$BASHOPTS"
set -u -o noglob; echo "$SHELLOPTS"
set +u +f
{
(SHELLOPTS=3; echo no); echo $?; SHELLOPTS=x true
(BASHOPTS=3; echo no); echo $?
unset SHELLOPTS; echo $?
f() { local BASHOPTS=3; echo $?; }; f
} 2>&1 | sed 's/^[^ ]*: line [0-9]*: //'
declare -p SHELLOPTS
export SHELLOPTS; env | grep ^SHELLOPTS=; set -f; env | grep ^SHELLOPTS=
