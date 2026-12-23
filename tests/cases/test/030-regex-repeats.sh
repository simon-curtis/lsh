# a repeat applies to everything before it, and one with nothing to repeat is an error
matches() {
    [[ $1 =~ $2 ]]
    echo "$2: $? ${BASH_REMATCH[*]}"
}
matches aaaaa 'a{2}{2}'
matches aaab 'a+?b'
matches ababc '(ab)+?c'
matches aaa 'a**'
matches aaa 'a{,2}'
matches aaa '^()*a'
for pattern in '*a' '+' 'a|*b' '(?:a)' '^*' 'a{' 'a{x}' 'a{2,1}' '(' '[a' '[[:none:]]' '[z-a]' '[[.xx.]]' 'a\' 'a{99999}'; do
    [[ kept =~ k(.) ]]
    message=$( { [[ a =~ $pattern ]]; } 2>&1)
    echo "${message##*: line *\[\[: }"
    [[ a =~ $pattern ]] 2>/dev/null
    echo "$? ${BASH_REMATCH[*]}"
done
