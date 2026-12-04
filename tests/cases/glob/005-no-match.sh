# an unmatched pattern stays literal
echo *.nothing
echo a?[xyz]
printf '<%s>\n' no*match "$HOME"/zz* | sed "s|$HOME|HOME|"
for f in *.c; do [ -e "$f" ] || echo "no files for $f"; done
