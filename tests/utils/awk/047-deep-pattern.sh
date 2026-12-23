# deeply nested groups match in a pattern of the program and in one built from a string
nested=$(printf '(%.0s' $(seq 2000))a$(printf ')%.0s' $(seq 2000))
echo bab | awk "{ sub(/$nested/, \"<&>\"); print }"
echo bab | awk -v pattern="$nested" '{ print match($0, pattern), $0 ~ pattern }'
