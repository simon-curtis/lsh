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
first=$!
start 301
second=$!
pkill -n -P $$ "$name"
wait $second
echo "newest: $?"
start 302
third=$!
pkill -o -P $$ "$name"
wait $first
echo "oldest: $?"
pkill -P $$ --euid="$UID" --uid="$UID" "$name"
wait $third
echo "user: $?"
