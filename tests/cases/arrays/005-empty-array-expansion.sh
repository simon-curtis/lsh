# an empty array expands to no words
a=()
f() { echo $#; }
f "${a[@]}"
f "${a[*]}"
f ${a[@]}
set -u
f "${a[@]}"
f ${a[@]+"${a[@]}"}
