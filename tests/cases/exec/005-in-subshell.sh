# exec in a subshell replaces only the subshell
( exec echo inner; echo no )
echo outer
x=$(exec echo captured; echo no); echo "$x"
( exec env grep -q zz /dev/null ); echo $?
