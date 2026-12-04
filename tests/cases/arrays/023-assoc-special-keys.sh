# keys with spaces, slashes and metacharacters
declare -A m
for k in 'a b' 'x/y' '$d' '*' 'q"q'; do m["$k"]="v:$k"; done
echo ${#m[@]}
for k in "${!m[@]}"; do echo "$k -> ${m[$k]}"; done | sort
