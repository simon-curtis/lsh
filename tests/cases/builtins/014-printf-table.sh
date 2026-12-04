# a table with padded columns
while IFS=, read -r name n price; do
  printf '%-8s|%3d|%7.2f\n' "$name" "$n" "$price"
done <<EOF
apple,3,0.5
banana,12,1.25
EOF
