# rotate letters with tr and with arithmetic, then compare
rot() {
    local text=$1 k=$2 i c code base out=
    for ((i=0; i<${#text}; i++)); do
        c=${text:i:1}
        case $c in
            [a-z]) base=97 ;;
            [A-Z]) base=65 ;;
            *) out+=$c; continue ;;
        esac
        printf -v code '%d' "'$c"
        code=$(( (code - base + k + 26) % 26 + base ))
        printf -v c "\\$(printf '%03o' "$code")"
        out+=$c
    done
    printf '%s\n' "$out"
}

msg='Hello, World! xyz XYZ 123'
enc=$(rot "$msg" 3)
echo "$enc"
rot "$enc" -3
r13=$(echo "$msg" | tr 'A-Za-z' 'N-ZA-Mn-za-m')
echo "$r13"
[ "$r13" = "$(rot "$msg" 13)" ] && echo match
echo "$r13" | tr 'A-Za-z' 'N-ZA-Mn-za-m'
echo "$msg" | tr -d '[:alpha:]'
echo "$msg" | tr -cd '[:digit:]'; echo
echo "$msg" | tr -s 'l ' | tr '[:lower:]' '[:upper:]'
printf '%x %o %X\n' 255 8 "'z"
printf '\x41\102\n'
