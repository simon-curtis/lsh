coproc cat
echo hey >&${COPROC[1]}
read -r line <&${COPROC[0]}
echo $line
number=$COPROC_PID
eval "exec ${COPROC[1]}>&-"
wait $number
echo "coproc $?"
yes 2>/dev/null | { exec 0<&-; echo closed; }
