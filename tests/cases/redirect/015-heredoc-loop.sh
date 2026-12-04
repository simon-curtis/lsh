# a here-document feeds a loop that sets variables
total=0
while read -r name qty; do
  total=$((total+qty))
  echo "$name:$qty"
done <<EOF
apple 3
pear 4
EOF
echo $total
