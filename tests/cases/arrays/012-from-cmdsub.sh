# an array built from command output is split on IFS
a=($(echo 'x  y z'))
echo ${#a[@]}
IFS=$'\n' b=($(printf 'l 1\nl 2\n'))
echo ${#b[@]} "${b[1]}"
unset IFS
c=("$(echo 'x y')"); echo ${#c[@]}
