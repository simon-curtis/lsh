# parse an INI file into an associative array keyed by section.name
shopt -s extglob
cat > cfg.ini <<'EOF'
; comment
top = level
[server]
  host = example.test
  port=8080
# another
[paths]
root = /srv/www ; not a comment
empty =
[server]
port = 9090
bad line here
EOF

declare -A ini
section=global n=0
while IFS= read -r line; do
    ((++n))
    line=${line##+([[:space:]])}
    line=${line%%+([[:space:]])}
    case $line in
        ''|';'*|'#'*) ;;
        '['*']')
            section=${line#[}
            section=${section%]} ;;
        *=*)
            key=${line%%=*}
            val=${line#*=}
            key=${key%%*([[:space:]])}
            val=${val##*([[:space:]])}
            ini[$section.$key]=$val ;;
        *) echo "line $n ignored: $line" ;;
    esac
done < cfg.ini

for k in $(printf '%s\n' "${!ini[@]}" | sort); do
    printf '%s=[%s]\n' "$k" "${ini[$k]}"
done
echo "${#ini[@]} keys"
[[ -v ini[paths.empty] ]] && echo "empty is set"
[[ -v ini[paths.nope] ]] || echo "nope is not"
