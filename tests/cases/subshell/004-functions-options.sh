# functions, options and positionals changed in ( ) do not escape
set -- a b
( f() { :; }; set -f; shopt -s nullglob; set -- z; echo $1 )
type -t f || echo no-f
case $- in *f*) echo f-set;; *) echo f-unset;; esac
shopt -q nullglob || echo nullglob-off
echo "$@"
