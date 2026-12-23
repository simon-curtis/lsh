exec 5> >(cat; echo done)
number=$!
echo one >&5
exec 6>&5 5>&-
echo two >&6
exec 6>&-
wait $number
echo three
exec 3>out
exec 4> >(cat >&3; echo end >&3)
number=$!
exec 3>&-
echo substitution >&4
exec 4>&-
wait $number
cat out
