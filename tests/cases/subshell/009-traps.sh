# an EXIT trap in ( ) runs when the subshell ends
trap 'echo parent-exit' EXIT
( trap 'echo child-exit' EXIT; echo in-child )
echo between
( echo no-trap-here )
echo end
