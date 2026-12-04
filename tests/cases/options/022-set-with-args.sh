# options and positional parameters in one set call
set -f -- *.x b
echo "$# $1"
case $- in *f*) echo f;; esac
set +f
set -e -- z
echo "$# $1"
