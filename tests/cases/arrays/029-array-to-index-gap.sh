# ${#a[@]} differs from the highest index
a=()
a[10]=x
echo ${#a[@]} "${!a[@]}" "${a[-1]}" "[${a[0]}]"
exit ${!a[@]}
