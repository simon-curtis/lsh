d=$(mktemp -d)
steps='
trap '\''echo "$((left - right)) steps half done"'\'' EXIT
eval "step() { left=\$((left + 1)) $(printf "between=\$((left + %d)) " {1..200000}) right=\$((right + 1)); }"
'
"$BASH" -c "$steps"'echo ready > "$1"; while :; do step; done' - "$d/ready" &
until [ -s "$d/ready" ]; do sleep 0.02; done
kill $!
wait $! 2> /dev/null
echo "from another process: $?"
"$BASH" -c "$steps"'(sleep 0.02; kill $$) & while :; do step; done' 2> /dev/null
echo "from a subshell: $?"
rm -rf "${d:?}"
