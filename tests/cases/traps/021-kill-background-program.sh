d=$(mktemp -d)
mkfifo "$d"/{1..9}
program='echo > "$1"; sleep 1; echo alive'
"$BASH" -c "$program" - "$d/1" &
read -r _ < "$d/1"
kill $!
wait $!
echo "program: $?"
"$BASH" -c "$program" - "$d/2" &
read -r _ < "$d/2"
(kill $!)
wait $!
echo "from a subshell: $?"
env "$BASH" -c "$program" - "$d/3" &
read -r _ < "$d/3"
kill $!
wait $!
echo "through env: $?"
(cd /; exec "$BASH" -c "$program" - "$d/4") &
read -r _ < "$d/4"
kill $!
wait $!
echo "exec: $?"
"$BASH" -c 'trap "echo handled; exit 4" TERM; echo > "$1"; while :; do sleep 0.02; done' - "$d/5" &
read -r _ < "$d/5"
kill $!
wait $!
echo "program with a trap: $?"
(trap "echo handled; exit 5" TERM; echo > "$d/6"; while :; do sleep 0.02; done) &
read -r _ < "$d/6"
kill $!
wait $!
echo "job with a trap: $?"
(trap "echo one; echo two" EXIT; echo > "$d/7"; while :; do sleep 0.02; done) &
read -r _ < "$d/7"
kill $!
wait $!
echo "job with an exit trap: $?"
(trap "" TERM; echo > "$d/8"; sleep 0.1; echo survived) &
read -r _ < "$d/8"
kill $!
wait $!
echo "job that ignores it: $?"
"$BASH" -c 'echo $$ > "$1"; sleep 0.1' - "$d/9" &
read -r number < "$d/9"
[[ $number == $! ]]
echo "process id: $?"
while kill -0 $! 2> /dev/null; do sleep 0.02; done
echo "ended"
rm -rf "${d:?}"
