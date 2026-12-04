# a temporary IFS before read does not persist
IFS=: read -r a b c <<< 'x:y:z:w'
echo "$a|$b|$c"
s='1 2'
set -- $s
echo $#
