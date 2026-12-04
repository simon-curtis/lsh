# binary search over a sorted word list
cat > words <<'EOF'
mango
apple
fig
cherry
banana
grape
elderberry
date
EOF
list=($(sort words))
echo "${list[@]}"

search() {
    local target=$1 lo=0 hi=$(( ${#list[@]} - 1 )) mid probes=0
    while (( lo <= hi )); do
        mid=$(( (lo + hi) / 2 ))
        (( probes++ ))
        if [[ ${list[mid]} == "$target" ]]; then
            echo "$target: index $mid in $probes probes"
            return 0
        elif [[ ${list[mid]} < $target ]]; then
            lo=$((mid + 1))
        else
            hi=$((mid - 1))
        fi
    done
    echo "$target: not found after $probes probes"
    return 1
}

misses=0
for w in apple mango date kiwi aardvark zebra fig; do
    search "$w" || let misses+=1
done
echo "misses=$misses"
grep -n . words | sort -t: -k2 | head -n 3
grep -x -e fig -e date words
grep -v 'e' words | tr '\n' ' '; echo
[ apple \< banana ] && echo lt
[[ 10 < 9 ]] && echo "string order"
(( 10 < 9 )) || echo "numeric order"
