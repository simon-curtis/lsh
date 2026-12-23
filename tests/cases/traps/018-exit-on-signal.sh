d=$(mktemp -d)
mkfifo "$d/ready"
for name in HUP TERM USR1 USR2 ALRM; do
    "$BASH" -c 'trap "echo bye" EXIT; echo > "$1/ready"; sleep 3 > /dev/null; echo alive' - "$d" 2> /dev/null &
    child=$!
    read -r _ < "$d/ready"
    kill -"$name" "$child"
    wait "$child" 2> /dev/null
    echo "$name during a program: $?"
done
for name in HUP INT TERM; do
    "$BASH" -c 'trap "echo bye" EXIT; for turn in 1 2 3; do kill -"$1" $$; done; echo alive' - "$name" 2> /dev/null
    echo "$name to itself: $?"
done
rm -rf "${d:?}"
