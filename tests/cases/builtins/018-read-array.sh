# read -a fills an array
read -r -a words <<< ' a  b c '
echo ${#words[@]} "${words[1]}"
IFS=: read -ra parts <<< 'x::y'
printf '<%s>\n' "${parts[@]}"
read -ra none <<< ''
echo ${#none[@]}
