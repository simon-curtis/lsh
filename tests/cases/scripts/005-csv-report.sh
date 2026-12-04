# summing a CSV by group
cat > sales.csv <<'EOF'
region,item,amount
north,apple,10
south,pear,5
north,pear,7
east,apple,3
south,apple,8
EOF
declare -A total
{
  read -r header
  while IFS=, read -r region item amount; do
    (( total[$region] += amount ))
  done
} < sales.csv
echo "$header"
for r in "${!total[@]}"; do printf '%-6s %4d\n' "$r" "${total[$r]}"; done | sort
tail -n +2 sales.csv | cut -d, -f2 | sort | uniq -c | sort -rn | while read -r n i; do echo "$i x$n"; done
