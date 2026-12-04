# IFS controls how read splits
IFS=: read -r u p uid rest <<< 'root:x:0:0:Root:/root'
echo "$u|$p|$uid|$rest"
IFS=, read -r a b c <<< '1,,3'
echo "[$a][$b][$c]"
IFS= read -r l <<< '   raw   '
echo "[$l]"
IFS=: read -r a b <<< 'k:v:'
echo "[$b]"
IFS=: read -r a b <<< 'k:v::w:'
echo "[$b]"
