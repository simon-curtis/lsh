# subshells nest
x=0
( x=1; ( x=2; ( echo $((x+=1)) ); echo $x ); echo $x )
echo $x
((x=5)); echo $x
