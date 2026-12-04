declare -A m=([a]="x y" [b]=$'q\'t')
declare -a l=(one "two three")
echo "${l[@]@K}"
echo "${l[@]@k}"
printf '<%s>\n' ${l[@]@k}
declare -A s=([k]=v)
echo "${s[@]@K}"
