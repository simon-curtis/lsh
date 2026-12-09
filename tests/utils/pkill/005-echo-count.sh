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
pkill -c -P $$ "$name"
echo "rc=$?"
wait
pkill -c -P $$ "$name"
echo "rc=$?"
start 300
pkill -e -P $$ "$name" | sed 's/[0-9][0-9]*/N/' | tr A-Z a-z
wait
start 300
pkill --echo --count --parent $$ "$name" | sed 's/pid [0-9][0-9]*/pid N/' | tr A-Z a-z
wait
