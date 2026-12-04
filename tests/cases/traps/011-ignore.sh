# trap '' ignores a signal
trap '' TERM INT
kill -TERM $$
echo survived
trap -p TERM
