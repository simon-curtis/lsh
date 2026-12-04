# quoting and expansions inside a compound assignment
v='p q'
a=($v "$v" '$v' $'t\tb' "")
echo ${#a[@]}
printf '<%s>\n' "${a[@]}"
b=(
  one # comment
  two
)
echo "${b[*]}"
