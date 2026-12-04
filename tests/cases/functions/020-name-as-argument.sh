# calling a function through a variable
cmd_start() { echo "starting $*"; }
cmd_stop() { echo stopping; }
dispatch() { local c=cmd_$1; shift; if declare -F "$c" >/dev/null; then "$c" "$@"; else echo "unknown ${c#cmd_}"; return 2; fi; }
dispatch start a b
dispatch stop
dispatch jump
