for i in 1 2; do echo "loop $i" & done | sort
(echo subshell &) | cat
f() { echo function & }
f | cat
while true; do echo while & break; done | cat
d=$(mktemp -d)
{ (sleep 0.2; echo redirect) & } > "$d/out"
wait
cat "$d/out"
rm -rf "${d:?}"
x=$( (sleep 0.2; echo capture) & )
echo "[$x]"
start=$SECONDS
pid=$(sleep 3 > /dev/null 2>&1 & echo started)
{ sleep 3 > /dev/null 2>&1 & echo "$pid"; } | cat
(( SECONDS - start < 2 )) && echo "redirected jobs let go"
echo outer | { cat & wait; }
echo top | "$BASH" -c 'cat & wait'
echo "a job reads /dev/null without job control"
