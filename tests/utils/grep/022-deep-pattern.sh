# deeply nested groups match, and a bound past the limit is refused
nested=$(printf '(%.0s' $(seq 5000))a$(printf ')%.0s' $(seq 5000))
printf 'a\nb\n' | grep -E "$nested"
printf 'a\nb\n' | grep -oE "$nested"
echo a | grep "${nested//[()]/\\&}"
echo a | grep -E 'a{32768}'
echo "$?"
