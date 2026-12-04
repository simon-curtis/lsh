# default IFS splits on space, tab and newline and trims the ends
x=$'  a \t b\n\nc  '
printf '<%s>\n' $x
set -- $x
echo $#
