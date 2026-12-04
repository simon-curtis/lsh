# mapfile and readarray with -t
printf 'a\nb c\n\nd\n' > f
mapfile -t lines < f
echo ${#lines[@]}
printf '<%s>\n' "${lines[@]}"
readarray raw < f
printf '%s' "${raw[@]}"
mapfile < f
echo ${#MAPFILE[@]}
