# deeply nested groups match, and a bound past the limit is refused
expr ab : "$(printf '\\(%.0s' $(seq 5000))a$(printf '\\)%.0s' $(seq 5000))"
expr a : 'a\{32768\}'
echo "$?"
