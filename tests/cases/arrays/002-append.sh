# += appends elements and strings
a=(x)
a+=(y 'z w')
echo ${#a[@]}
a+=s
echo "${a[0]}"
a[1]+=Y
printf '<%s>\n' "${a[@]}"
b+=(first); echo ${#b[@]} $b
