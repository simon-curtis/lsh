# a subshell's status and redirection
( echo a; echo b >&2; exit 5 ) > out 2> err
echo $?
cat out; cat err
( echo more; false ) >> out || echo "failed $?"; cat out
