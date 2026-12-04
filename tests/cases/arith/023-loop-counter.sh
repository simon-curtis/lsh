# a counter loop with (( )) conditions
i=0; sum=0
while (( i < 100 )); do
  (( i += 1 ))
  (( i % 2 )) && continue
  (( sum += i ))
done
echo $sum
exit $((sum % 256))
