# ${ } is not brace expansion
unset u
echo ${u:-a,b} "${u:-{x,y}}"
v=1; echo ${v}{a,b}
echo $v{a,b}
