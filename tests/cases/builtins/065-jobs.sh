# Without a terminal there is no job control: background jobs still get numbers, specs and statuses.
sleep 0.3 &
(sleep 0.2; exit 3) &
jobs
jobs -r | sort
wait %2; echo "wait %2: $?"
wait %1; echo "wait %1: $?"
jobs
sleep 5 &
kill %1 && wait %1; echo "killed: $?"
fg; echo "fg: $?"
bg; echo "bg: $?"
wait %9; echo "missing: $?"
case $- in *m*) echo monitor ;; *) echo no monitor ;; esac
true &
disown %1; echo "disown: $?"
jobs
