(sleep 0.3; exit 3) & slow=$!
(sleep 0.1; exit 4) & quick=$!
wait -n $slow $quick; echo "first of two: $?"
wait -n $slow; echo "the other: $?"
(sleep 0.1; exit 3) & slow=$!
(exit 4) & quick=$!
wait -n $slow; echo "only the slow one: $?"
wait -n; echo "then: $?"
wait -n; echo "then: $?"
(exit 5) & wait -np got; echo "$? $((got == $!))"
wait -n -p got; echo "$? <${got-unset}>"
(exit 6) & one=$!
(exit 7) & two=$!
wait -p got $one $two; echo "$? $((got == two))"
got=x; wait -p got; echo "$? <${got-unset}>"
got=x; wait -p got 99999999 2> /dev/null; echo "$? <${got-unset}>"
declare -A map
(exit 2) & wait -p 'map[key]' $!; echo "$? $((${map[key]} == $!))"
(exit 1) & wait -fn; echo "force: $?"
(exit 1) & wait -- $!; echo "after --: $?"
readonly fixed=1
(exit 3) & wait -p fixed $! 2> /dev/null; echo "readonly: $?"
messages() { "$@" 2>&1; echo $?; }
for words in '-p 1x' '-n -p a-b 1' '-n %7' '-n 99999999' '-n abc' '%7' 99999999 'abc 1' '1x 1'; do
    messages wait $words
done | sed 's/^.*: line [0-9]*: //'
