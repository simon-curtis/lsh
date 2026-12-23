exec 2>&1
"$BASH" -c 'exec >&-; sleep 0.3; echo late >&2' | { cat; echo end; }
"$BASH" -c 'exec >log; sleep 0.3; echo late >&2' | { cat; echo end; }
"$BASH" -c 'exec 3>&1 >log; echo kept >&3; exec 3>&-; sleep 0.3; echo late >&2' | { cat; echo end; }
"$BASH" -c '{ sleep 0.2; echo job; } & exec >&-; sleep 0.6; echo late >&2' | { cat; echo end; }
"$BASH" -c '( exec >&- ); echo after' | cat
"$BASH" -c 'exec <&- >&- 2>&-; echo one >file; echo two >>file; sed s/one/1/ <file >copy'
cat file copy
