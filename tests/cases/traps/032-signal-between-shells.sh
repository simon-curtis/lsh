d=$(mktemp -d)
start() {
    "$BASH" -c 'trap "$2" TERM; trap "echo bye" EXIT; echo ready > "$1"; for turn in {1..1000}; do [ -e "$1.go" ] && break; sleep 0.02; done; echo alive' - "$d/$1" "$2" &
    until [ -s "$d/$1" ]; do sleep 0.02; done
}
start shell 'echo handled; exit 1'
"$BASH" -c 'kill "$1"' - $!
wait $!
echo "kill from another shell: $?"
start pkill 'echo handled; exit 1'
pkill -TERM -P $$
wait $!
echo "pkill: $?"
start twice 'echo handled; : > "$1.go"'
kill $!
wait $!
echo "goes on after the trap: $?"
start ignored ''
kill $!
: > "$d/ignored.go"
wait $!
echo "ignored: $?"
start killed 'echo handled'
kill -KILL $! 2> /dev/null
wait $! 2> /dev/null
echo "KILL: $?"
start default -
kill $!
wait $! 2> /dev/null
echo "no trap for it: $?"
rm -rf "${d:?}"
