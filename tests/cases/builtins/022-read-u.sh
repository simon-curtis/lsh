# read -u reads from a descriptor
printf 'a\nb\n' > f
exec 4< f
read -r -u 4 x
read -r -u 4 y
read -r -u 4 z; echo $?
exec 4<&-
echo "$x$y[$z]"
