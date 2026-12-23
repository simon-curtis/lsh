# needs: signal-tools
env --ignore-signal=INT --ignore-signal=USR1 "$BASH" -c '
    trap -p INT USR1 USR2
    trap "echo x" INT
    echo "$?"
    trap - USR1
    (trap -p USR1)
    kill -INT $$
    echo alive
    list=$(trap -p)
    echo "$list" | grep -v PIPE
'
