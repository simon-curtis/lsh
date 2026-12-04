# sorting an array in place and by external sort
a=(33 4 -2 100 4 0)
n=${#a[@]}
for ((i=0; i<n-1; i++)); do
  for ((j=0; j<n-1-i; j++)); do
    if ((a[j] > a[j+1])); then t=${a[j]}; a[j]=${a[j+1]}; a[j+1]=$t; fi
  done
done
echo "${a[*]}"
printf '%s\n' "${a[@]}" | sort -nr > sorted
mapfile -t b < sorted
echo "${b[*]}"
