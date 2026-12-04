# ?: nests and only evaluates the chosen branch
x=5; a=0; b=0
echo $((x>3 ? 10 : 20))
echo $((x>10 ? 1 : x>4 ? 2 : 3))
echo $((x ? (a=1) : (b=1))) $a $b
