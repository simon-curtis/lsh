declare -n r=a[1]; r=5; r+=6; echo "$r"; ((r++)); echo "$r ${#r} ${r%2} ${!r}"; declare -p r a
[[ -v r ]]; echo $?
unset r; declare -p a; echo "${r-unset}"
declare -A m; declare -n k='m[k 1]'; k=5; echo "$k ${m[k 1]}"; k+=6; declare -p m; unset k; declare -p m k
list=(1 2 3); declare -n whole='list[@]'; echo "$whole"; for item in $whole; do echo "<$item>"; done
i=1; declare -n moving='list[i]'; echo "$moving"; i=2; echo "$moving"; moving=z
read moving <<< abc; declare -p list; printf -v moving %s pq; declare -p list
declare -n first=n[0] second=n[1]; first=1 second=2; declare -p n; echo $((first + second))
declare first=8; declare -p n
declare -i whole_numbers=(1); declare -n sum=whole_numbers[2]; sum=2+3; declare -p whole_numbers
{
export first; echo $?
(whole=1; echo no); echo $?
(first=(1 2); echo no); echo $?
} 2>&1 | sed 's/^[^ ]*: line [0-9]*: //'
