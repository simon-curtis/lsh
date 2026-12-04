# matched names are not split again
touch 'a b' 'c  d' '*'
for f in *; do echo "<$f>"; done
set -- *
echo $#
