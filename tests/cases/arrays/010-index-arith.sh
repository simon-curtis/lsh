# subscripts are arithmetic expressions
a=(10 11 12 13); i=1
echo ${a[i]} ${a[i+1]} ${a[$i*3]} ${a[${#a[@]}-1]}
a[i+i]=changed; echo "${a[2]}"
idx=(3 0); echo ${a[idx[0]]}
