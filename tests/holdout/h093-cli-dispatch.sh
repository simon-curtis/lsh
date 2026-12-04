# subcommand dispatcher with functions named cmd_*
db=store.txt
: > "$db"
cmd_add() {
    [[ $# -eq 2 ]] || return 2
    cmd_get "$1" >/dev/null && { echo "exists: $1"; return 1; }
    printf '%s\t%s\n' "$1" "$2" >> "$db"
}
cmd_get() {
    local k v
    while IFS=$'\t' read -r k v; do
        [[ $k == "$1" ]] && { echo "$v"; return 0; }
    done < "$db"
    return 1
}
cmd_del() {
    cmd_get "$1" >/dev/null || return 1
    grep -v "^$1	" "$db" > "$db.tmp"
    mv "$db.tmp" "$db"
}
cmd_list() { sort "$db" | tr '\t' '='; }
cmd_help() { declare -F | sed -n 's/^declare -f cmd_/  /p'; }

main() {
    local sub=${1:-help}
    shift 2>/dev/null
    if ! declare -F "cmd_$sub" >/dev/null; then
        echo "unknown command: $sub"
        return 127
    fi
    "cmd_$sub" "$@"
}

for line in "add colour blue" "add size 'extra large'" "add colour red" "get size" \
            "get nope" "add bad" "list" "del colour" "del colour" "list" "frob x" ""; do
    eval "set -- $line"
    echo "\$ $line"
    main "$@"
    rc=$?
    (( rc )) && echo "(exit $rc)"
done
type -t main cmd_add if echo no_such_thing
echo "$?"
