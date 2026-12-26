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
case $OSTYPE in
windows) second='-n 301 127' ;;
*) second='sleep 301$' ;;
esac
start 300
start 301
pkill -P $$ -f -- "$second"
echo "full: $?"
pkill -P $$ -x -f "$name"
echo "exact full: $?"
# A process that was killed takes a moment to go.
until [ "$(alive)" -lt 2 ]; do sleep 0.01; done
pkill -0 -c -P $$ "$name"
pkill -P $$ "$name"
wait
