# feed loops from heredocs and here-strings without losing state
total=0
declare -a names
while read -r name qty; do
    names+=("$name")
    total=$((total + qty))
done <<EOF
bolts 40
nuts $((20 * 2))
washers ${W:-15}
EOF
echo "${names[*]} => $total"

lost=0
printf '1\n2\n3\n' | while read -r n; do lost=$((lost + n)); done
echo "after pipe: $lost"
kept=0
while read -r n; do kept=$((kept + n)); done <<< "$(seq 3)"
echo "after herestring: $kept"

while read -r outer; do
    while read -r -u 3 inner; do
        printf '%s%s ' "$outer" "$inner"
    done 3<<< $'1\n2'
    echo
done <<'EOF'
a
b
EOF

exec 4<<'EOF'
header
row1
row2
EOF
read -r h <&4
read -r r1 <&4
echo "header=$h first=$r1 rest=$(cat <&4)"
exec 4<&-

i=0
for word in $(cat <<'EOF'
alpha beta
*literal
EOF
); do
    echo "$((i++)): $word"
done
