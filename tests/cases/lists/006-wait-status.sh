# wait $! returns the status of that job
(exit 7) &
wait $!; echo $?
false & p=$!
true & q=$!
wait $q; echo $?
wait $p; echo $?
