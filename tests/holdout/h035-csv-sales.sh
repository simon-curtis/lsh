# aggregate a CSV of sales without awk
cat > sales.csv <<'EOF'
region,product,units,price_cents
north,widget,4,250
south,widget,10,240
north,gadget,2,999
east,"doohickey",7,100
south,gadget,1,999
north,widget,6,250
EOF

declare -A units revenue
{
    IFS=, read -r -a header
    while IFS=, read -r region product n price; do
        product=${product//\"/}
        key=$region
        units[$key]=$(( ${units[$key]:-0} + n ))
        revenue[$key]=$(( ${revenue[$key]:-0} + n * price ))
    done
} < sales.csv

echo "columns: ${#header[@]} (${header[*]})"
printf '%-6s %5s %9s\n' region units revenue
for r in $(printf '%s\n' "${!units[@]}" | sort); do
    c=${revenue[$r]}
    printf '%-6s %5d %6d.%02d\n' "$r" "${units[$r]}" $((c / 100)) $((c % 100))
done

best= max=0
for r in "${!revenue[@]}"; do
    (( revenue[$r] > max )) && { max=${revenue[$r]}; best=$r; }
done
echo "best: $best"
tail -n +2 sales.csv | cut -d, -f2 | tr -d '"' | sort | uniq -c | sort -rn | sed 's/^ *//'
tail -n +2 sales.csv | sort -t, -k3,3n | head -n 2
