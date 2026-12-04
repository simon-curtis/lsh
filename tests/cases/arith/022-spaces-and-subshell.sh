# $(( is arithmetic, $( ( is a subshell
echo $(( 1 + 1 ))
echo $( (echo sub) )
echo $( (echo a); echo b )
x=$(( (1+2) * (3+4) )); echo $x
