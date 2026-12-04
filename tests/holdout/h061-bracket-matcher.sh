# check balanced brackets with a string used as a stack
check() {
    local s=$1 stack= i c top
    for ((i=0; i<${#s}; i++)); do
        c=${s:i:1}
        case $c in
            '('|'['|'{') stack+=$c ;;
            ')'|']'|'}')
                top=${stack: -1}
                case $top$c in
                    '()'|'[]'|'{}') stack=${stack%?} ;;
                    *) echo "bad '$c' at $i"; return 1 ;;
                esac ;;
        esac
    done
    if [ -n "$stack" ]; then
        echo "unclosed '$stack'"
        return 2
    fi
    echo balanced
}

n=0
while IFS= read -r line; do
    n=$((n+1))
    printf '%d %-16s ' "$n" "$line"
    check "$line" && continue
    echo "   (rc=$?)"
done <<'EOF'
a(b[c]{d})
((()
)(
{[(])}
no brackets
${x[$((1))]}
EOF
depth() {
    local s=${1//[^()]/} d=0 max=0
    while [ -n "$s" ]; do
        case $s in
            \(*) (( ++d > max )) && max=$d ;;
            *) ((d--)) ;;
        esac
        s=${s#?}
    done
    echo "$max"
}
depth '((a)((b(c))))'
