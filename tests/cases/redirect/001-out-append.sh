# > truncates and >> appends
echo one > f
echo two > f
echo three >> f
cat f
> f
wc -c < f | tr -d ' '
>> g; [ -f g ] && echo created
