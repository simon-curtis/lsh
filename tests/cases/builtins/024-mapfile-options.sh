# mapfile -n -s -O -d
seq 1 10 > f
mapfile -t -s 2 -n 3 a < f; echo "${a[*]}"
b=(x y); mapfile -t -O 1 -n 2 b < f; echo "${b[*]}"
mapfile -t -d : c <<< 'p:q:r'
echo ${#c[@]} "${c[1]}"
mapfile -t e <<< ''; echo ${#e[@]}
