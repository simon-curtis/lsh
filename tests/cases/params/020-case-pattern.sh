# case operators with a character pattern
x=banana
echo ${x^^a}
echo ${x^^[bn]}
echo ${x^b} ${x^a}
y=BANANA
echo ${y,,[AB]}
