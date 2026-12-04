# read splits into variables, the last takes the rest
read a b c <<< '  one   two three  four  '
echo "[$a][$b][$c]"
read x y <<< 'solo'
echo "[$x][$y]"
read <<< '  keep spaces  '
echo "[$REPLY]"
read line <<< '  trimmed  '
echo "[$line]"
