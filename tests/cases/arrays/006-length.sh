# element count and element length
a=(abc de '')
echo ${#a[@]} ${#a[*]} ${#a[0]} ${#a[2]} ${#a}
echo ${#nope[@]}
x=; echo ${#x[@]}
