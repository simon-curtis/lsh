# inventory tracker with associative arrays and a command loop
declare -A stock price
cat > ops <<'EOF'
add apple 10 30
add "banana" 5 20
add kiwi 3 55
sell apple 4
sell banana 9
sell mango 1
add apple 1 35
remove kiwi
remove kiwi
add dragon_fruit 2 300
EOF
sold=0 revenue=0 errors=0
while read -r cmd item qty cost; do
    item=${item//\"/}
    case $cmd in
        add)
            (( stock[$item] += qty ))
            price[$item]=$cost ;;
        sell)
            if [[ -z ${stock[$item]+x} ]]; then
                echo "no such item: $item"; ((++errors))
            elif (( stock[$item] < qty )); then
                echo "not enough $item: have ${stock[$item]}, want $qty"; ((++errors))
            else
                (( stock[$item] -= qty, sold += qty, revenue += qty * price[$item] ))
            fi ;;
        remove)
            if [[ -v stock[$item] ]]; then
                unset "stock[$item]" "price[$item]"
            else
                echo "cannot remove $item"; ((++errors))
            fi ;;
    esac
done < ops

printf '%s\n' "${!stock[@]}" | sort | while read -r k; do
    printf '%-13s qty=%-3d price=%d\n' "$k" "${stock[$k]}" "${price[$k]}"
done
echo "sold=$sold revenue=$revenue errors=$errors kinds=${#stock[@]}"
exit "$errors"
