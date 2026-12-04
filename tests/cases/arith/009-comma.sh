# the comma operator returns the last value
echo $((a=1, b=a+1, a+b))
echo $a $b
((c=3, d=c*c)); echo $d
for ((i=0, j=5; i<2; i++, j--)); do echo $i$j; done
