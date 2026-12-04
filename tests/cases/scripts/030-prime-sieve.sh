# a sieve using arrays and arithmetic loops
n=200
composite=()
primes=()
for ((i=2; i<=n; i++)); do
  [[ ${composite[i]} ]] && continue
  primes+=($i)
  for ((j=i*i; j<=n; j+=i)); do composite[j]=1; done
done
echo ${#primes[@]}
echo "${primes[@]:0:10}"
echo "${primes[-1]}"
