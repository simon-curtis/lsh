# arithmetic operators, assignment forms and loops
i=10
(( i += 5 )); echo $i
(( i -= 3, i *= 2 )); echo $i
(( i /= 5, i %= 3 )); echo $i
(( i <<= 4, i |= 3, i &= 14, i ^= 1 )); echo $i
echo $((i++)) $i $((++i)) $i $((i--)) $((--i))
echo $((2**3**2)) $((-2**2)) $((7/-2)) $((-7%3))
echo $((1 && 0)) $((1 || 0)) $((!5)) $((3 > 2 > 1))
x=0
echo $(( 0 && (x=5) )) $x $(( 1 || (x=7) )) $x
a=b b=c c=42
echo $((a)) $((a + 1))
arr=(10 20 30)
idx=1
echo $((arr[idx] + arr[idx+1])) $((arr[0]++)) ${arr[0]}
(( 0 )); echo "zero status $?"
(( 5 )); echo "nonzero status $?"
let "y = 3 + 4" z=y*2; echo $y $z
let w=0; echo "let status $?"
declare -i num
num="4*5"; echo $num
num+=2; echo $num
for ((p=1, q=10; p<q; p*=2, q--)); do printf '%d/%d ' $p $q; done; echo
echo $(( x > 3 ? x < 10 ? 1 : 2 : 3 ))
echo $[3+4]
unset nothing
echo $((nothing + 1)) $(( ))
echo $(( 9223372036854775807 )) $(( 9223372036854775807 + 1 ))
echo $(( 1,2,3 )) $(( (4+6)*(3-1)/4 ))
sum=0
for n in $(seq 100); do ((sum+=n)); done
echo $sum
