# looping over values and indices
a=(x 'y y' z)
for v in "${a[@]}"; do echo "($v)"; done
for i in "${!a[@]}"; do echo "$i:${a[$i]}"; done
for ((i=${#a[@]}-1; i>=0; i--)); do printf '%s;' "${a[i]}"; done; echo
