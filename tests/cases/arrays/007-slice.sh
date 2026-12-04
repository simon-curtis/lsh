# ${a[@]:offset:length}
a=(0 1 2 3 4 5)
echo "${a[@]:2}"
echo "${a[@]:1:2}"
echo "${a[@]: -2}"
echo "${a[@]: -4:2}"
echo "[${a[@]:9}]"
b=("${a[@]:4}"); echo ${#b[@]}
s=([1]=a [5]=b [9]=c); echo "${s[@]:2:1}"
