# quoted characters in a removal pattern are literal
x='a*b*c'
echo "${x#a\*}"
echo "${x%'*'c}"
echo "${x##*"*"}"
p='*b'
echo "${x#$p}"
echo "[${x#"$p"}]"
y='[1] item'
echo "${y#\[*\] }"
