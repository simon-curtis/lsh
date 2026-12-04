# an unquoted delimiter expands $, $() and $(())
n=world
cat <<EOF
hello $n ${n^^}
sum $((1+2)) $(echo sub) `echo back`
"quotes" 'stay' \$literal \\ \` \"
~ * {a,b}
joined \
line
EOF
