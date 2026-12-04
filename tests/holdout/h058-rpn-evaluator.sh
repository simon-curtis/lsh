# reverse polish notation evaluator using an array stack
rpn() {
    local -a st=()
    local tok a b
    set -f
    for tok in $1; do
        case $tok in
            +|-|\*|/|%)
                (( ${#st[@]} >= 2 )) || { set +f; echo "underflow"; return 1; }
                b=${st[-1]}; unset 'st[-1]'
                a=${st[-1]}; unset 'st[-1]'
                st+=($(( a $tok b ))) ;;
            dup) st+=("${st[-1]}") ;;
            swap)
                a=${st[-1]} b=${st[-2]}
                st[-1]=$b st[-2]=$a ;;
            drop) unset 'st[-1]' ;;
            sum)
                a=0
                for b in "${st[@]}"; do ((a+=b)); done
                st=($a) ;;
            -[0-9]*|[0-9]*) st+=("$tok") ;;
            *) set +f; echo "unknown token $tok"; return 2 ;;
        esac
    done
    set +f
    echo "stack: ${st[*]}"
}

total=0
for prog in "3 4 + 5 *" "10 2 / 3 -" "5 dup * dup *" "1 2 swap -" "9 8 7 drop -" \
            "1 2 3 4 5 sum" "-3 4 %" "+" "2 foo" "100 7 % 100 7 /"; do
    printf '%-18s ' "$prog"
    rpn "$prog"
    total=$((total + $?))
done
echo "status total $total"
