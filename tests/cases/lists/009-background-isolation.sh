# a background command is a subshell
v=1
v=2 true &
{ v=3; cd /; } &
wait
echo $v
x=$(echo hi & wait)
echo $x
