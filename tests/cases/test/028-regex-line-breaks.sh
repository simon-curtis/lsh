# a line break is an ordinary character to a regex, and the anchors match only the ends of the text
matches() {
    [[ $1 =~ $2 ]]
    echo "$? $(printf '%q ' "${BASH_REMATCH[@]}")"
}
break=$'\n'
matches "a${break}b" 'a.b'
matches "a${break}b" '(.*)'
matches "a${break}b" 'a[^x]b'
matches "a${break}b" '^b'
matches "a${break}b" 'a$'
matches "a${break}" 'a$'
matches "a${break}" '^.*$'
matches "a${break}b${break}c" "^(.*)${break}(.*)\$"
matches $'a\rb' 'a.b'
shopt -s nocasematch
matches "A${break}B" 'a.b'
