# wait -n returns the status of the next job to finish
(sleep 0.1; exit 2) &
(exit 3) &
wait -n; echo $?
wait -n; echo $?
