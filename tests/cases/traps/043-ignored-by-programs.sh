# needs: signal-tools
# A program ignores what trap '' ignores, and in the background also INT and QUIT
show() { "$BASH" -c 'trap -p' | grep -v PIPE; }
trap '' INT USR1
show
(show)
echo "$(show)"
{ show; } | cat
trap 'echo hi' INT
show
trap - USR1
show; echo none
(trap '' TERM; exec "$BASH" -c 'trap -p')
echo background
show & wait
(trap 'echo own' INT; trap -p; show; kill -INT $BASHPID; echo on) & wait
(trap - INT; show) & wait
cat <(show)
trap - INT
for body in '/usr/bin/sleep 0.4' 'sleep 0.4' 'sleep 0.4; echo alive' '/usr/bin/sleep 0.4; echo alive'; do
    for signal in INT QUIT TERM; do
        eval "{ $body; } &"
        sleep 0.2
        kill -$signal $!
        wait $! 2> /dev/null
        echo "$body $signal $?"
    done
done
