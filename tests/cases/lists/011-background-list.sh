# & applies to a whole && list
true && echo chained > f &
wait
cat f
echo one > a & echo two > b & wait
cat a b
