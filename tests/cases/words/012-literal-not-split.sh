# IFS applies to expansion results only, not to literal text
IFS=a
x=banana
printf '<%s>\n' $x
printf '<%s>\n' banana
IFS=o
echo foo bool
v=foo
echo $v
