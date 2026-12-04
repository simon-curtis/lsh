# recursive functions with locals
fact() { local n=$1; if ((n<=1)); then echo 1; else echo $(( n * $(fact $((n-1))) )); fi; }
fact 6
fib() { local n=$1 a b; ((n<2)) && { r=$n; return; }; fib $((n-1)); a=$r; fib $((n-2)); b=$r; r=$((a+b)); }
fib 10; echo $r
