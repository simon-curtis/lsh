# BASH_SOURCE and FUNCNAME inside a function and a sourced file
f() { echo "${FUNCNAME[0]} ${FUNCNAME[1]}"; }
g() { f; }
g
echo "${BASH_SOURCE[0]##*/}"
echo 'echo "in ${BASH_SOURCE[0]##*/}"' > lib.sh
. ./lib.sh
[ "${BASH_SOURCE[0]}" = "$0" ] && echo main-script
