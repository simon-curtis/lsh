# quotes inside $() inside double quotes start a fresh quoting context
x="a   b"
echo "$(echo "$x")"
echo "$(echo "inner $(echo "deeper  $x")")"
echo "$(echo ')' "(" '"')"
printf '<%s>\n' "$(printf '%s|' "one two" 'three')"
