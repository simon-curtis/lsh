# a sparse literal keeps its indices through appends, an empty one has none
a=([2]=b [7]='c d')
printf '<%s>\n' "${!a[@]}" "${a[@]}"
a+=(e)
echo "${!a[@]}"
e=()
echo "${#e[@]} [${!e[@]}]"
