# sieve of Eratosthenes and prime factorisation
limit=200
composite=()
primes=()
for ((i=2; i<=limit; i++)); do
    if [[ ! ${composite[i]} ]]; then
        primes+=($i)
        for ((j=i*i; j<=limit; j+=i)); do composite[j]=1; done
    fi
done
echo "count=${#primes[@]}"
echo "first: ${primes[@]:0:10}"
echo "last: ${primes[@]: -5}"
factor() {
    local n=$1 p out=()
    for p in "${primes[@]}"; do
        (( p * p > n )) && break
        local e=0
        until (( n % p )); do ((n /= p, e++)); done
        case $e in
            0) ;;
            1) out+=("$p") ;;
            *) out+=("$p^$e") ;;
        esac
    done
    (( n > 1 )) && out+=("$n")
    local IFS='*'
    echo "$1 = ${out[*]}"
}
for n in 2 12 97 360 1024 9991 30030; do factor $n; done
printf '%s\n' "${primes[@]}" | tail -n +2 | head -n 20 | paste - - - - | tr '\t' ' '
twins=0 prev=0
for p in "${primes[@]}"; do
    (( p - prev == 2 )) && (( ++twins ))
    prev=$p
done
echo "twins=$twins"
