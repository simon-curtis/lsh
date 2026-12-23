d=$(mktemp -d)
until_ready() { until [ -s "$1" ]; do sleep 0.02; done; }
program='echo ready > "$1"; sleep 1; echo alive'
"$BASH" -c "$program" - "$d/1" &
until_ready "$d/1"
kill $!
wait $!
echo "program: $?"
"$BASH" -c "$program" - "$d/2" &
until_ready "$d/2"
(kill $!)
wait $!
echo "from a subshell: $?"
env "$BASH" -c "$program" - "$d/3" &
until_ready "$d/3"
kill $!
wait $!
echo "through env: $?"
(cd /; exec "$BASH" -c "$program" - "$d/4") &
until_ready "$d/4"
kill $!
wait $!
echo "exec: $?"
"$BASH" -c 'trap "echo handled; exit 4" TERM; echo ready > "$1"; while :; do sleep 0.02; done' - "$d/5" &
until_ready "$d/5"
kill $!
wait $!
echo "program with a trap: $?"
(trap "echo handled; exit 5" TERM; echo ready > "$d/6"; while :; do sleep 0.02; done) &
until_ready "$d/6"
kill $!
wait $!
echo "job with a trap: $?"
(trap "echo one; echo two" EXIT; echo ready > "$d/7"; while :; do sleep 0.02; done) &
until_ready "$d/7"
kill $!
wait $!
echo "job with an exit trap: $?"
(trap "" TERM; echo ready > "$d/8"; sleep 0.1; echo survived) &
until_ready "$d/8"
kill $!
wait $!
echo "job that ignores it: $?"
"$BASH" -c 'echo $$ > "$1"; sleep 0.1' - "$d/9" &
until_ready "$d/9"
read -r number < "$d/9"
[[ $number == $! ]]
echo "process id: $?"
while kill -0 $! 2> /dev/null; do sleep 0.02; done
echo "ended"
rm -rf "${d:?}"
