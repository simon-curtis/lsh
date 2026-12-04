# substr with starts and lengths that are out of range or not whole numbers
awk 'BEGIN{
  for (i = -1; i <= 6; i++) printf "%s|", substr("hello", i, 2); print ""
  for (n = -1; n <= 3; n += 0.5) printf "%s|", substr("hello", 2, n); print ""
  for (i = 0; i <= 3; i += 0.25) printf "%s|", substr("hello", i); print ""
  print substr("hello", 9) "|" substr("hello", 1.5, 1) "|" substr("hello", 2.5, 2) "|" substr("", 1, 1) "|"
}'
