# $0 is the script path
echo "${0##*/}"
basename "$0" .sh
f() { echo "${0##*/}"; }
f
set -- a b
echo "${0##*/}"
