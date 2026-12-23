# \1 matches the text of the first group again
matches() {
    [[ $1 =~ $2 ]] 2>/dev/null
    echo "$2: $? $(printf '<%s>' "${BASH_REMATCH[@]}")"
}
matches abcabc '(abc)\1'
matches abab '^(ab)\1$'
matches abac '^(ab)\1$'
matches aabbccdd '(.)\1(.)\2$'
matches 'say "it'"'"'s"' "([\"']).*\\1"
matches aaaaaa '^(a+)\1$'
matches aaaaa '^(a+)\1$'
matches abcab '(a|ab)(c|bcd)?.*\1'
matches ab '(a)|b\1'
matches aa '\1(a)'
matches aa '(a\1)'
shopt -s nocasematch
matches abAB '(ab)\1'
