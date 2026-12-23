d=$(mktemp -d)
echo 'trap "echo inner" EXIT; "$@"' > "$d/inner"
chmod +x "$d/inner"
"$BASH" -c 'trap "echo outer" EXIT; echo ready > "$1/one"; value=$("$1/inner" sleep 1); echo alive' - "$d" &
until [ -s "$d/one" ]; do sleep 0.02; done
sleep 0.05
kill $!
wait $! 2> /dev/null
echo "in a substitution: $?"
"$BASH" -c 'trap "echo outer" EXIT; "$1/inner" true; echo ready > "$1/two"; sleep 1; echo alive' - "$d" &
until [ -s "$d/two" ]; do sleep 0.02; done
kill $!
wait $! 2> /dev/null
echo "after it: $?"
"$BASH" -c 'value=$("$1/inner" true); echo ready > "$1/three"; sleep 1; echo alive' - "$d" &
until [ -s "$d/three" ]; do sleep 0.02; done
kill $!
wait $! 2> /dev/null
echo "without a trap around it: $?"
rm -rf "${d:?}"
