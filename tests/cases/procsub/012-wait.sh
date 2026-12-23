# $! names the last process substitution, and wait gives its status
true <(exit 3); one=$!
wait $one; echo "input: $?"
wait $one; echo "again: $?"
echo hi > >(cat; exit 4); wait $!; echo "output: $?"
: <(exit 5) <(exit 6); wait $!; echo "last of two: $?"
echo later > >(sleep 0.1; cat); wait; echo "bare"
: <(sleep 0.1; exit 5); wait -n; echo "next: $?"
while read -r line; do echo "$line"; done < <(echo one; exit 7)
wait $!; echo "loop: $?"
(exit 2) & job=$!
: <(exit 3)
[[ $! == "$job" ]]; echo "names the job: $?"
wait $job; echo "job: $?"
jobs
