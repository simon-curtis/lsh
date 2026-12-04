# many keys survive insertion
declare -A m
for ((i=0; i<500; i++)); do m[key$i]=$i; done
echo ${#m[@]} ${m[key0]} ${m[key499]}
s=0; for v in "${m[@]}"; do ((s+=v)); done; echo $s
printf '%s\n' "${!m[@]}" | sort | head -n 3
