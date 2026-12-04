# break and continue inside one loop
for i in 1 2 3 4 5 6; do
  [ $i = 2 ] && continue
  [ $i = 5 ] && break
  echo $i
done
echo status=$? last=$i
