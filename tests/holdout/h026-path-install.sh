# add entries to a PATH-like variable without duplicates
add_path() {
    local dir=${1%/} where=${2:-append}
    case ":$SEARCH:" in
        *":$dir:"*) return 1 ;;
    esac
    if [[ $where == prepend ]]; then
        SEARCH=$dir${SEARCH:+:$SEARCH}
    else
        SEARCH=${SEARCH:+$SEARCH:}$dir
    fi
}

remove_path() {
    local IFS=: part
    local -a keep=()
    for part in $SEARCH; do
        [[ $part == "$1" ]] || keep+=("$part")
    done
    SEARCH="${keep[*]}"
}

SEARCH=
add_path /usr/bin
add_path /bin/
add_path /opt/tool/bin prepend
add_path /bin || echo "dup /bin"
add_path "/c/Program Files/Git/bin"
add_path /usr/bin/ prepend || echo "dup /usr/bin"
echo "$SEARCH"
remove_path /bin
echo "$SEARCH"
IFS=: read -ra parts <<<"$SEARCH"
printf '%d: %s\n' "${#parts[@]}" "${parts[0]}"
for i in "${!parts[@]}"; do
    echo "$i=${parts[i]}"
done
echo "$SEARCH" | tr ':' '\n' | sort | paste -s -d';' -
