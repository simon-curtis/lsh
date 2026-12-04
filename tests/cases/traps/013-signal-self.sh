# a trapped signal sent to the script runs its handler
trap 'echo got-usr1' USR1
kill -USR1 $$
echo after
trap 'echo got-term; exit 5' TERM
kill $$
echo not-reached
