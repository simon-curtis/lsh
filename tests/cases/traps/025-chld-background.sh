trap 'echo "chld $?"' CHLD
/bin/true & wait; echo "all $?"
(exit 4) & wait $!; echo "pid $?"
wait $!; echo "again $?"
(exit 5) & wait -n; echo "next $?"
wait -n; echo "none $?"
rm -f gate
(exit 6) & first=$!
(until [ -e gate ]; do sleep 0.01; done; exit 7) & second=$!
wait $first; echo "first $?"
echo open; : > gate
wait $second; echo "second $?"
rm -f gate
(until [ -e gate ]; do sleep 0.01; done; exit 8) & (exit 9) &
wait -n; echo "ended first $?"
echo open; : > gate
wait -n; echo "ended last $?"
rm -f gate
/bin/true & /bin/true & (exit 1) & wait; echo three
/bin/true | /bin/true & wait; echo "two stages"
! /bin/true | cat | /bin/true & wait; echo "three stages"
(/bin/true | /bin/true) & wait; echo "one subshell"
/bin/true | /bin/true && /bin/true & wait; echo "one list"
{ /bin/true; (exit 1); } & wait; echo "one group"
for item in 1 2; do /bin/true; done & wait; echo "one loop"
fn() { /bin/true; /bin/true; }
fn & wait; echo "one function"
value=1 & wait; echo "one assignment"
nosuchprogram 2> /dev/null & wait; echo "one missing program"
sleep 5 & kill $!; wait $! 2> /dev/null; echo "killed $?"
read word < <(echo hi); wait $!; echo "process substitution $word"
coproc { read line; exit 3; }
echo go >&${COPROC[1]}; wait $COPROC_PID; echo "coprocess $?"
rm -f gate
(until [ -e gate ]; do sleep 0.01; done) & trap - CHLD; : > gate; wait; echo "trap removed first"
trap 'echo late' CHLD
rm -f gate
