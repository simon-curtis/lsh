# printf -v assigns to a variable or element
printf -v x '%03d' 7
echo "$x"
printf -v y '%s;' a b c
echo "$y"
printf -v 'a[2]' hi
echo "${a[2]} ${!a[@]}"
printf -v nl 'l\n'
echo ${#nl}
f() { local z; printf -v z inner; echo "$z"; }
f; echo "[${z-unset}]"
