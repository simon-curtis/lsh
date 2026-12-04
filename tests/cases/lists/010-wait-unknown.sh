# wait for a process that is not a child gives 127
wait 1 2>/dev/null
echo $?
wait 1 2>/dev/null || echo failed
wait; echo $?
