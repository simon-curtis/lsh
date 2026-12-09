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
for flag in -9 -KILL -SIGKILL --signal=HUP "--signal 1" "--signal SIGUSR1"; do
    start 300
    pkill -P $$ $flag "$name"
    wait $!
    echo "$flag: $?"
done
start 300
pkill -0 -P $$ "$name"
echo "rc=$?"
pkill -P $$ "$name"
wait
