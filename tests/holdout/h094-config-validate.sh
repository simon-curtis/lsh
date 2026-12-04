# validate key value config against a schema
cat > schema <<'EOF'
port int 1 65535
mode enum dev,test,prod
name str 1 12
verbose bool
retries int 0 10
EOF
cat > config <<'EOF'
port=70000
mode=prod
name=a-very-long-service-name
verbose=maybe
extra=1
EOF
declare -A conf seen
while IFS== read -r k v; do conf[$k]=$v; done < config
errors=0
err() { echo "error: $*"; errors=$((errors+1)); }
while read -r key type a b; do
    seen[$key]=1
    if [[ ! ${conf[$key]+set} ]]; then
        err "$key missing"
        continue
    fi
    val=${conf[$key]}
    case $type in
        int)
            [[ $val =~ ^-?[0-9]+$ ]] || { err "$key not a number"; continue; }
            (( val >= a && val <= b )) || err "$key=$val outside $a..$b" ;;
        enum)
            [[ ,$a, == *,"$val",* ]] || err "$key=$val not in {$a}" ;;
        str)
            (( ${#val} >= a && ${#val} <= b )) || err "$key length ${#val}" ;;
        bool)
            [[ $val == true || $val == false ]] || err "$key=$val not boolean" ;;
    esac
done < schema
for k in $(printf '%s\n' "${!conf[@]}" | sort); do
    [[ ${seen[$k]-} ]] || echo "warning: unknown key $k"
done
echo "$errors error(s)"
exit "$errors"
