# the status of an ended job stays there for its process id until a bare wait
(exit 3) & one=$!
(exit 4) & two=$!
wait -n; wait -n; wait -n; echo "none left: $?"
wait $one; echo "one: $?"
wait $two; echo "two: $?"
wait $one; echo "one again: $?"
wait -n $two $one; echo "first of both: $?"
wait
wait $one 2> /dev/null; echo "after a bare wait: $?"
(exit 7) & seven=$!
sleep 0.1
jobs > /dev/null
wait $seven; echo "after jobs: $?"
(exit 8) & eight=$!
wait %%; wait $eight; echo "after its job spec: $?"
(wait $eight 2> /dev/null; echo "in a subshell: $?")
(exit 6) & six=$!
sleep 0.1
disown $six
wait $six; echo "disowned: $?"
