# $var is substituted as text before evaluation
x='1+2'
echo $(($x*3)) $((x*3))
op='+'; echo $((5 $op 6))
set -- 4 5; echo $(($1*$2)) $((${#}+10))
echo $(( $(echo 6) * 7 ))
