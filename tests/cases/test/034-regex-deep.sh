# deep and large patterns match without ending the shell, on any thread
repeated() {
    local piece
    printf -v piece '%*s' "$2" ''
    printf '%s' "${piece// /$1}"
}
matches() {
    [[ $1 =~ $2 ]]
    echo "$3: $? ${#BASH_REMATCH[@]} <${BASH_REMATCH[0]}>"
}
open=$(repeated '(' 6000)
nested="${open}a$(repeated ')' 6000)"
matches a "$nested" nested
matches b "$nested" 'nested without a match'
echo "$(matches a "$nested" substitution)"
(matches a "$nested" subshell)
matches a "$nested" pipeline | cat
matches a "$nested" background &
wait
matches ab "$(repeated '(' 300)a$(repeated ')?' 300)b" optional
matches c "$(repeated '(a|' 1000)c$(repeated ')' 1000)" alternation
matches aa "(a)$(repeated '(' 1500)\\1$(repeated ')' 1500)" 'nested reference'
matches a "a$(repeated '{1}' 1000)" 'once each'
matches "$(repeated a 3000)" '^(a{30}){100}$' product | tail -c 5
matches "$(repeated a 3000)b" "$(repeated '(a)' 3000)b" 'many groups' | tail -c 5
matches a 'a{32768}' bound 2>/dev/null
matches aabaa '(b|(a)a)\2' 'group of another start'
