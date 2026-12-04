# negative subscripts count from the end
a=(a b c d)
echo ${a[-1]} ${a[-4]}
a[-1]=Z; echo "${a[@]}"
unset 'a[-1]'; echo "${a[@]}"
( echo ${a[-9]} ) 2>/dev/null
echo "after $?"
