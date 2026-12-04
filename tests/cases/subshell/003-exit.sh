# exit leaves only the subshell
( echo in; exit 3; echo no )
echo $?
( false )
echo $?
(exit 12)
