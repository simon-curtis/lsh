d=$(mktemp -d)
for name in HUP TERM USR1 USR2 ALRM; do
    "$BASH" -c 'trap "echo bye" EXIT; echo ready > "$1"; sleep 3 > /dev/null; echo alive' - "$d/$name" 2> /dev/null &
    child=$!
    until [ -s "$d/$name" ]; do sleep 0.02; done
    kill -"$name" "$child"
    wait "$child" 2> /dev/null
    echo "$name during a program: $?"
done
for name in HUP INT TERM; do
    "$BASH" -c 'trap "echo bye" EXIT; for turn in 1 2 3; do kill -"$1" $$; done; echo alive' - "$name" 2> /dev/null
    echo "$name to itself: $?"
done
rm -rf "${d:?}"
