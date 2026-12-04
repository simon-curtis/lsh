# "${a[@]}" keeps elements and "${a[*]}" joins them
a=('a  b' '' c)
printf '1<%s>\n' "${a[@]}"
printf '2<%s>\n' "${a[*]}"
printf '3<%s>\n' ${a[@]}
IFS=,; printf '4<%s>\n' "${a[*]}"
