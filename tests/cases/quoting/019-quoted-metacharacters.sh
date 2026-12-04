# quoted operators are plain arguments
printf '<%s>\n' ';' '&&' '||' '|' '>' '<' '(' ')' '&'
op='|'
echo a $op b
r='>out'
echo hi $r
ls
