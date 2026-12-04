# arithmetic errors quote the expression and the text from the failing token on
for e in '2+' '2+ ' '2 * * 3' '2 3 ' '1/0 ' ' 5 % 0' 'x=5,x/=0' '1+(2/0)' 'a b c' '3 ? 4 ' '08+1' '2**-1' 'a[' '7 ? : 3'; do
  ( eval "echo \$(($e))" ) 2>&1 | sed 's/^.*\.sh: //'
done
