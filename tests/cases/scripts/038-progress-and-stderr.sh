# separating data on stdout from logging on stderr
log() { printf '[%s] %s\n' "$1" "${*:2}" >&2; }
compute() { local n; for n; do log info "n=$n"; echo $((n*10)); done; }
data=$(compute 1 2 3 2>trace)
echo "$data" | paste -sd' ' -
cat trace
quiet() { "$@" >/dev/null 2>&1; }
quiet compute 9 && echo quiet-ok
