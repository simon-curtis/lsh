# expressions may span lines and be quoted inside
total=$((
  1 +
  2 +
  3
))
echo $total "$(( total * 2 ))" "n=$((total))"
