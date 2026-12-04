# a line-oriented integer calculator with variables
declare -A vars
evaluate() {
    local expr=$1 name
    while [[ $expr =~ (\$([a-z]+)) ]]; do
        name=${BASH_REMATCH[2]}
        [[ -v vars[$name] ]] || { echo "undefined $name"; return 3; }
        expr=${expr//"${BASH_REMATCH[1]}"/(${vars[$name]})}
    done
    [[ $expr =~ ^[0-9+*/%()\ \<\>\&\|\^~!=?:-]+$ ]] || { echo "bad input"; return 2; }
    (result=$(( expr ))) 2>/dev/null || { echo "math error"; return 1; }
    result=$(( expr ))
}

while IFS= read -r line; do
    case $line in
        '') continue ;;
        [a-z]*=*)
            name=${line%%=*}
            if evaluate "${line#*=}"; then
                vars[$name]=$result
                echo "$name <- $result"
            fi ;;
        *)
            if evaluate "$line"; then echo "$line => $result"
            else echo "  (status $?)"
            fi ;;
    esac
done <<'EOF'
2+3*4
(2+3)*4

a=7*6
b=$a/5
$a % $b
2**10
1<<4 | 3
10/0
$zz + 1
rm -rf
-7/2
-7%2
5>3 ? 100 : 200
!0 + ~5
c=$a-100
$c*$c
EOF
echo "vars: ${#vars[@]}"
