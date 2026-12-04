# a lone or trailing dollar stays literal
echo $ "$" a$ "b$" $% "$/" $=
x='$y'
echo "$x" $x
echo "cost: \$5 and $"
