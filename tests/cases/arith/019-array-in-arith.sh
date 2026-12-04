# array elements in arithmetic
a=(10 20 30); i=1
echo $((a[0]+a[i]+a[i+1])) $((a)) 
((a[1]++)); ((a[2]+=5))
echo "${a[@]}"
declare -A h; k=x
((h[$k]++)); ((h[$k]++)); echo ${h[x]}
