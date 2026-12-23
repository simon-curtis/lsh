(while :; do :; done) &
kill $!
wait $! 2> /dev/null
echo "loop: $?"
{ (while :; do :; done); echo alive; } &
kill $!
wait $! 2> /dev/null
echo "nested: $?"
(trap "echo handled; exit 9" TERM; kill $BASHPID; echo alive)
echo "to itself with a trap: $?"
(kill $BASHPID; echo alive) 2> /dev/null
echo "to itself: $?"
