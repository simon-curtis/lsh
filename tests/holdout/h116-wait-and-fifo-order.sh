# background producers write files that are merged in order
produce() {
    local id=$1 n=$2
    sleep "0.0$((4 - id))"
    seq "$n" | sed "s/^/p$id-/" > "part$id"
    return "$id"
}
pids=()
for id in 1 2 3; do
    produce $id $((id + 1)) &
    pids+=($!)
done
sum=0
for p in "${pids[@]}"; do
    wait "$p"
    sum=$((sum + $?))
done
echo "status sum=$sum"
cat part1 part2 part3 | paste -sd' ' -
wc -l < part3 | tr -d ' '

( sleep 0.02; echo done > flag ) &
tries=0
until [[ -s flag ]]; do
    sleep 0.005
    (( ++tries > 150 )) && break
done
cat flag
wait
echo "wait all: $?"
false &
wait $!
echo "failed job: $?"
true & wait -n; echo "wait -n: $?"
{ echo bg-group; echo second; } > bg.out &
wait
cat bg.out
