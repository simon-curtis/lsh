# mapfile from a process substitution
mapfile -t a < <(seq 3)
echo ${#a[@]} "${a[*]}"
mapfile -t b < <(:)
echo ${#b[@]}
