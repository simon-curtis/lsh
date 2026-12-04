# recursive functions over nested bracket lists
flatten() {
    local s=$1 tok
    s=${s//[/ [ }
    s=${s//]/ ] }
    local depth=0 out=() max=0
    for tok in $s; do
        case $tok in
            '[') ((++depth > max)) && max=$depth ;;
            ']') ((depth--)) ;;
            *) out+=("$tok") ;;
        esac
    done
    echo "${out[*]} (depth $max)"
}

permute() {
    local prefix=$1 rest=$2 i
    if [[ -z $rest ]]; then
        printf '%s ' "$prefix"
        return
    fi
    for ((i=0; i<${#rest}; i++)); do
        permute "$prefix${rest:i:1}" "${rest:0:i}${rest:i+1}"
    done
}

gcd() { (( $2 == 0 )) && { echo "$1"; return; }; gcd "$2" $(( $1 % $2 )); }
fact() { local n=$1; ((n <= 1)) && { echo 1; return; }; echo $(( n * $(fact $((n - 1))) )); }
ackermann() {
    local m=$1 n=$2
    if ((m == 0)); then R=$((n+1))
    elif ((n == 0)); then ackermann $((m-1)) 1
    else ackermann $m $((n-1)); ackermann $((m-1)) $R
    fi
}

flatten '[1 [2 3] [[4] 5] 6]'
flatten '[[[[deep]]]]'
permute '' abc; echo
permute '' wxyz | tr ' ' '\n' | grep -c .
echo "$(gcd 1071 462) $(gcd 17 5)"
fact 12
ackermann 2 3; echo "$R"
