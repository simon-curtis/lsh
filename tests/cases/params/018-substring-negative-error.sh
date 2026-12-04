# a length that ends before the offset is an error
x=abc
( echo "${x:2:-2}" ) 2>/dev/null
echo status=$?
echo "[${x:3:0}]" "[${x: -5}]"
