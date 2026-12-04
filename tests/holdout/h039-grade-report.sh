# compute letter grades from a scores file
cat > scores <<'EOF'
ann 92 88 95
bob 71 64 80
cy 55 49 61
dee 100 100 99
eve 83 90 78
EOF

grade() {
    local s=$1
    if   (( s >= 90 )); then echo A
    elif (( s >= 80 )); then echo B
    elif (( s >= 70 )); then echo C
    elif (( s >= 60 )); then echo D
    else echo F
    fi
}

declare -A dist
best=0 worst=101
while read -ra row; do
    name=${row[0]}
    marks=("${row[@]:1}")
    sum=0
    for m in "${marks[@]}"; do ((sum += m)); done
    avg=$(( (sum + ${#marks[@]} / 2) / ${#marks[@]} ))
    g=$(grade "$avg")
    dist[$g]+="$name "
    (( avg > best )) && { best=$avg; top=$name; }
    (( avg < worst )) && { worst=$avg; bottom=$name; }
    printf '%-4s %3d %s\n' "${name^}" "$avg" "$g"
done < scores

for g in A B C D F; do
    members=${dist[$g]-}
    printf '%s: %s\n' "$g" "${members% }"
done
echo "top=$top($best) bottom=$bottom($worst)"
