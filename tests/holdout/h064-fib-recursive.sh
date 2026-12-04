# fibonacci by recursion, memoisation and iteration
fib() {
    local n=$1
    if (( n < 2 )); then
        echo "$n"
    else
        echo $(( $(fib $((n-1))) + $(fib $((n-2))) ))
    fi
}

declare -a memo=(0 1)
calls=0
fib_memo() {
    local n=$1
    ((calls++))
    if [[ -z ${memo[n]} ]]; then
        fib_memo $((n-1))
        local a=$REPLY
        fib_memo $((n-2))
        memo[n]=$((a + REPLY))
    fi
    REPLY=${memo[n]}
}

fib_iter() {
    local a=0 b=1 i
    for ((i=0; i<$1; i++)); do
        ((b = a + b, a = b - a))
    done
    echo $a
}

for n in 0 1 2 7 10; do
    echo "fib($n) = $(fib $n)"
done
fib_memo 60
echo "memo 60 = $REPLY calls=$calls entries=${#memo[@]}"
echo "iter 60 = $(fib_iter 60)"
echo "iter 90 = $(fib_iter 90)"
[ "$(fib_iter 10)" = "$(fib 10)" ] && echo agree
seq 0 10 | while read -r i; do printf '%s ' "$(fib_iter "$i")"; done; echo
