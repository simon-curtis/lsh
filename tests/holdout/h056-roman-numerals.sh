# convert between integers and roman numerals
to_roman() {
    local n=$1 out= i
    local vals=(1000 900 500 400 100 90 50 40 10 9 5 4 1)
    local syms=(M CM D CD C XC L XL X IX V IV I)
    for i in "${!vals[@]}"; do
        while (( n >= vals[i] )); do
            out+=${syms[i]}
            (( n -= vals[i] ))
        done
    done
    echo "$out"
}
from_roman() {
    local s=$1 total=0 prev=0 i v
    declare -A val=([I]=1 [V]=5 [X]=10 [L]=50 [C]=100 [D]=500 [M]=1000)
    for ((i=${#s}-1; i>=0; i--)); do
        v=${val[${s:i:1}]}
        [[ -n $v ]] || return 1
        if ((v < prev)); then ((total -= v)); else ((total += v)); fi
        prev=$v
    done
    echo "$total"
}

for n in 1 4 9 14 40 90 444 1987 2024 3999; do
    r=$(to_roman $n)
    back=$(from_roman "$r")
    printf '%4d %-10s %s\n' "$n" "$r" "$([ "$back" -eq "$n" ] && echo ok || echo BAD)"
done
from_roman MCMXCIV
from_roman ABC || echo "invalid ($?)"
