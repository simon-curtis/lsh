program='sleep 20; echo alive'
"$BASH" -c "$program" &
kill $!
wait $!
echo "default signal: $?"
"$BASH" -c "$program" &
kill -9 $!
wait $!
echo "KILL: $?"
"$BASH" -c "$program" &
kill -s HUP $!
wait $!
echo "HUP: $?"
"$BASH" -c "$program" &
(kill $!)
wait $!
echo "from a subshell: $?"
"$BASH" -c "$program" &
kill %%
wait %%
echo "by job: $?"
(exec "$BASH" -c "$program") &
sleep 0.2
kill $!
wait $!
echo "exec: $?"
"$BASH" -c "exit 1" &
wait $!
echo "failure without a signal: $?"
"$BASH" -c "sleep 0.3; exit 1" &
kill -0 $!
wait $!
echo "signal 0: $?"
((SECONDS < 20))
echo "ended at once: $?"
