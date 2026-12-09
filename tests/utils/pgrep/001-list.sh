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
pgrep -P $$ "$name"
echo "none: $?"
pgrep -c -P $$ "$name"
echo "count none: $?"
start 300
start 301
pgrep -P $$ "$name" | sed 's/[0-9][0-9]*/N/'
pgrep -P $$ "$name" >/dev/null
echo "rc=$?"
pgrep -c -P $$ "$name"
pgrep -l -P $$ "$name" | sed 's/[0-9][0-9]*/N/' | tr A-Z a-z
pgrep -d, -P $$ "$name" | sed 's/[0-9][0-9]*/N/g'
pgrep --delimiter ' and ' --list-name --parent $$ "$name" | sed 's/[0-9][0-9]*/N/g' | tr A-Z a-z
pkill -P $$ "$name"
wait
