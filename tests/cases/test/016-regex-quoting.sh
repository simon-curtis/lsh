# quoted parts of a regex are literal
[[ abc =~ a.c ]] && echo dot
[[ abc =~ "a.c" ]] || echo quoted-literal
[[ a.c =~ a\.c ]] && echo escaped
re='^(foo|bar)[[:space:]]+(.*)$'
[[ 'bar   baz qux' =~ $re ]] && echo "${BASH_REMATCH[1]}|${BASH_REMATCH[2]}"
[[ x =~ "$re" ]] || echo var-quoted
[[ 'a b' =~ a\ b ]] && echo space
[[ aaa =~ ^(a|b){3}$ ]] && echo interval
