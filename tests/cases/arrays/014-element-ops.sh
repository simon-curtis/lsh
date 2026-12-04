# defaults and string operators on one element
a=(path/file.sh)
echo "${a[0]##*/}" "${a[0]%.sh}" "${a[1]:-none}" "${a[0]:0:4}"
: ${a[2]:=set}
echo "${a[2]}" ${#a[@]}
