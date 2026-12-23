# deeply nested groups match, and a bound past the limit is refused
nested=$(printf '(%.0s' $(seq 5000))a$(printf ')%.0s' $(seq 5000))
echo bab | sed -E "s/$nested/<\\1>/"
echo a | sed -E 's/a{32768}/x/'
echo "$?"
