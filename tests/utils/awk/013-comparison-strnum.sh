# string and numeric comparison under the strnum rules
printf '10 9\nabc 10\n2 2.0\n 5 5\n' > f
awk '{print ($1 < $2), ($1 == $2)}' f
awk 'BEGIN{print ("10" < "9"), (10 < 9), ("abc" < "abd"), ("" < "a"), (x == 0), (x == "")}'
awk 'BEGIN{x = "10"; y = 9; print (x < y)}'
echo '10' | awk '{x = $1; print (x < 9), (x "" < 9)}'
echo '1e1 10' | awk '{print ($1 == $2)}'
echo '0x10 16' | awk '{print ($1 == $2)}'
echo 'a,,b' | awk -F, '{print ($2 == 0), ($2 == ""), ($5 == 0), ($5 == "")}'
awk 'BEGIN{if ("a" > "B") print "lower after upper"}'
