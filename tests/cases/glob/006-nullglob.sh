# nullglob removes unmatched patterns
shopt -s nullglob
echo [ *.none ]
a=(*.none); echo ${#a[@]}
for f in *.none; do echo never; done
touch x.none
a=(*.none); echo ${#a[@]} ${a[0]}
shopt -u nullglob
echo *.gone
