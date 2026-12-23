trap 'echo "caught $?"' USR1
sleep 1.5 & (sleep 0.1; kill -USR1 $$; sleep 0.1) & wait -n; echo "next: $?"
wait
start() {
    sleep 0.4 & job=$!
    (sleep 0.1; kill -USR1 $$) &
}
start; wait $job; echo "process id: $?"
wait $job; echo "again: $?"
wait
start; wait; echo "bare: $?"
wait; echo "again: $?"
start; wait %sleep; echo "job spec: $?"
wait
start; wait $job || echo "failed: $?"
wait
trap '' USR1
start; wait $job; echo "ignored: $?"
wait
(trap 'echo handled' TERM; sleep 0.3 & wait; echo "in a job: $?") &
sleep 0.1; kill $!; wait $!; echo "the job: $?"
(trap 'echo bye' EXIT; sleep 2 & wait; echo alive) &
sleep 0.1; kill $!; wait $! 2> /dev/null; echo "killed job: $?"
trap 'exit 9' USR1
start; wait $job; echo alive
