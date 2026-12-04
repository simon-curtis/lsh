# compound assignment operators
x=10
echo $((x+=5)) $((x-=3)) $((x*=2)) $((x/=5)) $((x%=3))
echo $((x<<=4)) $((x>>=1)) $((x|=3)) $((x&=6)) $((x^=7)) $x
((y=z=4)); echo $y $z
