# export -f passes a function to a child shell, and names that are not shell names pass through
f() { echo a; if true; then echo b; fi; }
g() { :; }
export -f f
type f
declare -F
env | grep -c '^BASH_FUNC_f%%='
"$BASH" -c 'f; declare -F'
export -fn f
"$BASH" -c 'declare -F'
env 'A(b)=1' "$BASH" -c 'env | grep "^A(b)="'
