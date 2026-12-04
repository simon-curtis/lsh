# names need no dollar, unset and empty are zero, values are re-evaluated
a=3; e=
echo $((a+1)) $(($a+1)) $((nope+1)) $((e+1))
expr='a*4'
echo $((expr)) $((expr+1))
b=a; echo $((b*b))
