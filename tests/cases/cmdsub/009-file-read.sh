# $(< file) reads a file
printf 'l1\nl2\n\n' > f
x=$(< f)
echo "$x"
echo "[$(<f)]"
{ v=$(< missing); } 2>/dev/null
echo $? "[$v]"
