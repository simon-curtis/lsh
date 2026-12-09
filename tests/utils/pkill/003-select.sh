case $OSTYPE in
windows) name=ping ;;
*) name=sleep ;;
esac
alive() {
    pkill -0 -c -P $$ -x "$name"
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
start 301
pkill -P $$ "${name%?}."
echo "partial name: $?"
wait
start 300
pid=$(pkill -0 -e -P $$ "$name" | sed 's/.*pid \([0-9]*\))/\1/')
pkill -0 -p 1,$pid
echo "pid: $?"
pkill -0 -p $pid no-such-name
echo "pid and name: $?"
pkill -P $$ -x "${name%?}"
echo "exact part: $?"
pkill -P $$ "$(echo "$name" | tr a-z A-Z)"
echo "case: $?"
pkill -P $$ -i "$(echo "$name" | tr a-z A-Z)"
echo "ignore case: $?"
wait
