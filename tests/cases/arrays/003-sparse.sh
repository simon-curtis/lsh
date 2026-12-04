# sparse indices
a=([5]=five [2]=two)
a[9]=nine
echo "${!a[@]}"
echo "${a[@]}"
echo ${#a[@]}
a+=(ten)
echo "${!a[@]}"
b=(x [3]=y z)
echo "${!b[@]}"
