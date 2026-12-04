# $"..." behaves as a double-quoted string in the C locale
n=world
echo $"hello $n"
printf '<%s>\n' $"a  b" $"" x$"y"z
echo $"cost \$5 $((1+1))"
