# compound assignment of an associative array
declare -A m=([a]=1 [b]=2)
m+=([c]=3 [a]=9)
for k in $(printf '%s\n' "${!m[@]}" | sort); do echo "$k=${m[$k]}"; done
m=([z]=26)
echo ${#m[@]} ${m[z]}
