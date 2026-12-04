# break N and continue N across nested loops
for i in 1 2 3; do
  for j in a b c; do
    [ $j = b ] && continue 2
    [ $i = 3 ] && break 2
    echo $i$j
  done
  echo not-here
done
for x in 1 2; do while true; do break 5; done; echo no; done
echo end $x
