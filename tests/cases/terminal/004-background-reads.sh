# needs: terminal
# Runs the script on standard input in an interactive shell at a terminal of its own.
at_prompt() {
    cat > script
    script -qec "env --default-signal=INT,QUIT $BASH --norc -ic '. ./script'" /dev/null < /dev/null 2>&1 | tr -d '\r\004' | sed -E 's/\^D//; s/[0-9]{4,}/PID/g; s/^(ba|l)sh: //'
}
for command in 'read word' 'read -s word' 'read -t 0.1 word' '{ read word; echo "$word"; }' 'mapfile lines' '/usr/bin/cat' '(/usr/bin/cat)'; do
    echo "$command"
    at_prompt <<END
$command &
sleep 0.4
jobs
jobs -l
jobs -r
wait
echo "wait \$?"
wait %1
echo "wait %1 \$?"
kill -KILL %1
END
done
echo a signal from kill
at_prompt <<'END'
/usr/bin/sleep 5 &
kill -STOP %1
sleep 0.2
jobs
jobs -l
bg
sleep 0.1
jobs
kill %1
wait %1
echo "$?"
END
