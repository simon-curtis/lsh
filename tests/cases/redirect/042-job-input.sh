echo text >file
"$BASH" -c 'cat <&0 & wait' <file
echo 1
"$BASH" -c '{ cat; } <&0 & wait' <file
echo 2
"$BASH" -c 'cat & wait' <file
echo 3
"$BASH" -c '{ cat & wait; } <&0' <file
echo 4
"$BASH" -c 'cat <&0 | cat & wait' <file
echo 5
"$BASH" -c '( cat <&0 ) & wait' <file
echo 6
"$BASH" -c 'exec <file; cat & wait'
echo 7
"$BASH" -c '{ exec <file; cat & wait; } </dev/null'
echo 8
echo pipe | { cat & wait; }
exec 3> >(cat & wait; echo end)
echo lost >&3
exec 3>&-
wait $!
