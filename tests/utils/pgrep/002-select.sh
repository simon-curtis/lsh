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
first=$(pgrep -P $$ "$name")
start 301
pgrep -c -P $$ "${name%?}."
pgrep -c -P $$ -x "${name%?}"
pgrep -c -P $$ -i -x "$(echo "$name" | tr a-z A-Z)"
pgrep -c -p 1,$first
pgrep -c -p $first no-such-name
pgrep -c --euid="$UID" --uid="$UID" -P $$ "$name"
[ "$(pgrep -o -P $$ "$name")" = "$first" ]
echo "oldest is the first: $?"
[ "$(pgrep -n -P $$ "$name")" = "$first" ]
echo "newest is the first: $?"
pgrep -v -P $$ no-such-name | grep -c "^$first\$"
pgrep -v -P $$ -x "$name" | grep -c "^$first\$"
pkill -P $$ "$name"
wait
