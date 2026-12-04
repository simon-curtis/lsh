# unset leaves a hole
a=(a b c d)
unset 'a[1]'
echo ${#a[@]} "${!a[@]}" "[${a[1]-gone}]"
a=("${a[@]}")
echo "${!a[@]}"
unset a
echo ${#a[@]}
