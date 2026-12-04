# copying an array and its scalar view
a=(1 '2 3')
b=("${a[@]}")
b[0]=x
echo "${a[0]} ${b[0]} ${#b[@]}"
c="${a[@]}"; echo "$c"
s=scalar; s[1]=more; echo ${#s[@]} "${s[0]}"
