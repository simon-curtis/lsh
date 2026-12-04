# brace expansion happens before variables
n=3
echo {1..$n}
echo {a,$n}
a=A b=B
echo {$a,$b}x
eval echo {1..$n}
