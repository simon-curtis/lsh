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
start 301
pgrep -a -P $$ "$name" | grep -c ' 30[01]'
pgrep -c -f -P $$ ' 301'
pgrep -c -f -x -P $$ "$name"
pkill -P $$ "$name"
wait
