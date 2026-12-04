# an array built from a glob keeps names with spaces
touch 'a b.txt' c.txt
files=(*.txt)
echo ${#files[@]}
printf '<%s>\n' "${files[@]}"
