d=$(mktemp -d)
end_during() {
    rm -f "$d/ready" "$d/ended"
    "$BASH" -c 'trap "echo bye >> \"$2\"" EXIT; coproc sleep 3; echo ready > "$1"; '"$1"'; echo alive >> "$2"' - "$d/ready" "$d/ended" > /dev/null 2>&1 &
    until [ -s "$d/ready" ]; do sleep 0.02; done
    sleep 0.05
    kill $!
    wait $! 2> /dev/null
    echo "$? $(cat "$d/ended"): $1"
}
end_during 'env sleep 3'
end_during 'sleep 3'
end_during 'read -r line <&"${COPROC[0]}"'
end_during 'mapfile lines <&"${COPROC[0]}"'
end_during 'select word in one two; do :; done <&"${COPROC[0]}"'
end_during 'wait'
end_during 'wait -n'
end_during 'sleep 3 | cat'
end_during 'shopt -s lastpipe; sleep 3 | read -r line'
end_during 'while :; do :; done'
end_during 'while :; do continue; done'
end_during 'sort <&"${COPROC[0]}"'
end_during 'awk "{ print }" <&"${COPROC[0]}"'
end_during 'awk "BEGIN { while (++count < 30000000); }"'
end_during 'grep never <&"${COPROC[0]}"'
end_during 'find . -maxdepth 0 -exec sleep 3 \;'
end_during '(sleep 3)'
end_during '(for ((turn = 0; turn < 300; turn++)); do sleep 0.01; done)'
end_during 'value=$(sleep 3)'
end_during 'cat <(sleep 3)'
end_during 'trap "while :; do :; done" USR1; kill -USR1 $$'
end_during 'trap "sleep 3 & wait" USR1; kill -USR1 $$'
rm -rf "${d:?}"
