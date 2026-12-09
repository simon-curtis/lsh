case $OSTYPE in
windows) name=ping ;;
*) name=sleep ;;
esac
alive() {
    pgrep -c -P $$ -x "$name"
}
start() {
    before=$(alive)
    case $name in
    ping) /c/windows/system32/ping.exe -n "$1" 127.0.0.1 >/dev/null & ;;
    *) /usr/bin/sleep "$1" & ;;
    esac
    until [ "$(alive)" -gt "$before" ]; do sleep 0.01; done
}
start 300
first=$(pgrep -P $$ -x "$name")
start 301
second=$(pgrep -n -P $$ -x "$name")
ps -p $first -o pid= | grep -c "^ *$first\$"
[ "$(ps -o ppid= -p $first)" -eq $$ ]
echo "parent is the shell: $?"
ps --ppid $$ -o pid= | grep -c -e "^ *$first\$" -e "^ *$second\$"
ps -e -o pid= | grep -c -e "^ *$first\$" -e "^ *$second\$"
ps -A -N -o pid= | grep -c -e "^ *$first\$"
ps -N -p $first -o pid= | grep -c -e "^ *$first\$" -e "^ *$second\$"
ps -C "$name" -o ppid= | grep -c "^ *$$\$"
ps -p "$first $second" -o pid= | wc -l
ps -q $first,$second -o pid= | wc -l
ps p $first -o pid= | grep -c "^ *$first\$"
ps $first | wc -l
ps -s "$(ps -o sess= -p $first | tr -d " ")" -o pid= | grep -c "^ *$first\$"
ps ax -o pid= | grep -c "^ *$second\$"
ps -ax -o pid= | grep -c "^ *$second\$"
ps -aux | grep -c "^[^ ]* *$second "
[ "$(ps --sort=-pid -o pid= -p $first,$second | head -1)" -eq $((first > second ? first : second)) ]
echo "sorted down: $?"
[ "$(ps k pid -o pid= -p $first,$second | head -1)" -eq $((first < second ? first : second)) ]
echo "sorted up: $?"
ps -p 2147483640 -o pid=
echo "rc=$?"
pkill -P $$ -x "$name"
wait
