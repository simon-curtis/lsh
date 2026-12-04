# load a dotenv file with quotes, comments and interpolation
cat > .env <<'EOF'
# database
DB_HOST=localhost
DB_PORT=5432
export DB_NAME="my app db"
DB_PASS='p@ss $word # not comment'
DB_URL="postgres://${DB_HOST}:${DB_PORT}/x"
TRAILING=value # trailing comment
EMPTY=
1BAD=nope
=alsobad
HASH="a#b"
EOF

load_env() {
    local line key val name
    while IFS= read -r line || [ -n "$line" ]; do
        [[ $line =~ ^[[:space:]]*(#|$) ]] && continue
        line=${line#export }
        if ! [[ $line =~ ^([A-Za-z_][A-Za-z0-9_]*)=(.*)$ ]]; then
            echo "reject: $line"
            continue
        fi
        key=${BASH_REMATCH[1]} val=${BASH_REMATCH[2]}
        case $val in
            \'*\') val=${val:1:${#val}-2} ;;
            \"*\")
                val=${val:1:-1}
                while [[ $val =~ \$\{([A-Z_]+)\} ]]; do
                    name=${BASH_REMATCH[1]}
                    val=${val//"\${$name}"/${!name}}
                done ;;
            *) val=${val%% #*} ;;
        esac
        printf -v "$key" '%s' "$val"
        export "$key"
        loaded+=("$key")
    done < "$1"
}

loaded=()
load_env .env
for k in "${loaded[@]}"; do
    printf '%s=<%s>\n' "$k" "${!k}"
done
env | grep '^DB_' | sort
