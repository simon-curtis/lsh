# pre and post increment and decrement
i=5
echo $((i++)) $i
echo $((++i)) $i
echo $((i--)) $i
echo $((--i)) $i
((i++)); ((++i)); echo $i
echo $((- -i)) $((+ +i))
