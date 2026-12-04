# compound and element assignment
a=(one two three)
a[3]=four
echo "${a[0]} ${a[3]} $a ${a}"
echo ${#a[@]}
a=()
echo ${#a[@]} "[${a-unset}]"
