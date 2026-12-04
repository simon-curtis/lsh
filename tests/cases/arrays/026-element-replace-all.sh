# pattern operators over a whole array with * and @
a=(aa ab ba)
echo "${a[*]//a/-}"
echo "${a[@]#a}"
echo "${a[@]%%a*}"
x=("${a[@]/#b}"); echo ${#x[@]}
