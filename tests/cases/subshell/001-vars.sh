# assignments in ( ) do not escape
x=1; ( x=2; y=3; echo $x ); echo $x "[${y-unset}]"
( unset x ); echo $x
a=(1); (a+=(2); echo ${#a[@]}); echo ${#a[@]}
(readonly x); x=3; echo $x
