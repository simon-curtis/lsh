# local arrays and passing elements to functions
a=(global)
f() { local a=(l1 l2); echo ${#a[@]}; g "${a[@]}"; }
g() { local got=("$@"); echo "${got[1]} ${a[0]}"; }
f
echo "${a[@]}"
