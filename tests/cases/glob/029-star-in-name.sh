# needs: special-names
# a matched name that is itself a pattern is not matched again
touch 'a b' 'c  d' '*'
for f in *; do echo "<$f>"; done
set -- *
echo $#
echo "$1"
