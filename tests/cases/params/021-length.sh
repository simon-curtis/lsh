# ${#x} counts characters
x='a b  c'; e=
echo ${#x} ${#e} ${#unset_var}
set -- abcd ef
echo ${#1} ${#2} ${#}
n=$((12345*10)); echo ${#n}
a=(xx yyy z)
echo ${#a} ${#a[1]} ${#a[@]}
