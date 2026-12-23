exec 3>out 4>&3
exec 3>&-
echo copy >&4
exec 4>&-
cat out
exec 3>out
{ exec 3>&-; } 3>other
echo around >&3
( exec 3>&- )
echo subshell >&3
{ exec 3>&-; echo piped; } | cat
echo pipeline >&3
echo $(exec 3>&-; echo captured)
echo capture >&3
{ sleep 0.1; echo job >&3; } &
exec 3>&-
wait
cat out
exec 3>out
coproc { sleep 0.1; echo coproc >&3; }
number=$COPROC_PID
exec 3>&-
wait $number
cat out
exec {named}>out
( exec {named}>&- )
echo named >&$named
exec {named}>&-
cat out
exec 3>out 4<missing 2>/dev/null
echo "status $?"
echo still
