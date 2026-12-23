"$BASH" -c 'exec > >(tee log) 2>&1; echo one; echo two >&2' | cat
sort log
"$BASH" -c 'exec > >(while read -r line; do echo "$line"; done; echo end); for ((i = 0; i < 5000; i++)); do echo "$i"; done' | tail -n 2
"$BASH" -c 'exec 3> >(sleep 0.1; cat); trap "echo trap >&3" EXIT; echo body >&3' | cat
"$BASH" -c '( exec > >(sleep 0.1; cat); echo nested )' | cat
echo both &> >(cat)
wait $!
echo joined >& >(cat)
wait $!
echo appended >> >(cat)
wait $!
{ echo error >&2; } 2> >(sed s/e/E/)
wait $!
set -o noclobber
echo clobber > >(cat)
wait $!
