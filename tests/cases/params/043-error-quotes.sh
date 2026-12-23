# The message of ${name?message} has quotes of its own, also inside double quotes.
check() {
    (eval "$1") 2>&1 | sed 's/^.*line [0-9]*: //'
}
value='two  spaces'
check "echo \"\${nope?'a b'}\""
check "echo \"\${nope?'a}b'}\""
check "echo \"\${nope?'\$value'}\""
check 'echo "${nope?"$value" \$value a\b}"'
check "echo \"\${nope:-'a b'}\""
show() {
    echo "${1?'a b' "c d"}"
}
declare -f show
