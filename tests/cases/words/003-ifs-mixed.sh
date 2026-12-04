# whitespace around a non-whitespace IFS character is part of one delimiter
IFS=' :'
x='  a : b::c  d :  '
printf '<%s>\n' $x
set -- $x
echo $#
