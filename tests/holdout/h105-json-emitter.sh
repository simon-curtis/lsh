# emit JSON from shell data with escaping
json_escape() {
    local s=$1
    s=${s//\\/\\\\}
    s=${s//\"/\\\"}
    s=${s//$'\n'/\\n}
    s=${s//$'\t'/\\t}
    s=${s//$'\r'/\\r}
    printf '"%s"' "$s"
}
json_array() {
    local sep= x
    printf '['
    for x; do
        printf '%s' "$sep"
        if [[ $x =~ ^-?(0|[1-9][0-9]*)$ || $x == @(true|false|null) ]]; then
            printf '%s' "$x"
        else
            json_escape "$x"
        fi
        sep=,
    done
    printf ']'
}
shopt -s extglob

declare -A obj=(
    [name]='tool "beta"'
    [path]='C:\tools\bin'
    [note]=$'line1\nline2\tend'
    [count]=3
)
{
    echo '{'
    keys=($(printf '%s\n' "${!obj[@]}" | sort))
    last=${keys[-1]}
    for k in "${keys[@]}"; do
        v=${obj[$k]}
        [[ $v =~ ^[0-9]+$ ]] || v=$(json_escape "$v")
        comma=,
        [[ $k == "$last" ]] && comma=
        printf '  "%s": %s%s\n' "$k" "$v" "$comma"
    done
    echo '}'
} > out.json
cat out.json
json_array 1 -2 007 true null 'a,b' '' yes; echo
json_array; echo
grep -c '":' out.json
