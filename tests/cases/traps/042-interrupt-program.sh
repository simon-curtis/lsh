# needs: signal-tools
# Ctrl+C reaches the shell and its program at once, and counts for that program alone
interrupt() {
    env --default-signal=INT setsid "$BASH" -c "$1" > "$2" 2> /dev/null &
    until grep -q ready "$2"; do sleep 0.02; done
    sleep 0.1
    kill -INT -- "-$!"
    wait "$!"
}
index=0
for script in \
    'trap "echo trapped" INT; echo ready; env sleep 5; echo one two | grep -o two; echo end' \
    'trap "echo trapped" INT; echo ready; (env sleep 5; echo no); echo "$?"; echo one two | grep -o two' \
    'trap "echo trapped" INT; echo ready; text=$(env sleep 5; echo no); echo "$text $?"; echo one two | grep -o two' \
    'trap "echo trapped" INT; echo ready; env sleep 5 | cat; echo one two | grep -o two' \
    'trap "echo trapped" INT; echo ready; env sleep 5 && echo yes || echo "no $?"' \
    'trap "echo trapped" INT; echo ready; (trap "echo inner" INT; env sleep 5; echo on); echo "$?"' \
    'trap "echo trapped" INT; echo ready; (sleep 5; echo no); echo "$?"; (trap "echo inner" INT; sleep 0.1; echo on)' \
    'leave() { trap "echo trapped; return 3" INT; echo ready; env sleep 5; echo no; }; leave; echo "$?"' \
    'trap "echo bye" EXIT; echo ready; env sleep 5; echo no'; do
    for turn in 1 2 3 4; do
        index=$((index + 1))
        interrupt "$script" "out$index"
    done
    sort "out$((index - 3))" "out$((index - 2))" "out$((index - 1))" "out$index" | uniq -c
    cat "out$index"
done
