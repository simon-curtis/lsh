# without -r backslashes escape and join lines
printf 'a\\ b c\nd\\\ne\n' > f
{ read x y; read z; } < f
echo "[$x][$y][$z]"
{ read -r x y; read -r z; } < f
echo "[$x][$y][$z]"
