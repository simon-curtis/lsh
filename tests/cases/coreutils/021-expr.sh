# expr arithmetic, comparison and match status
expr 2 + 3 \* 4
expr 10 / 3
expr 7 % 4
expr 1 = 1
expr 1 = 2; echo $?
expr 0 + 0; echo $?
expr length abcd
expr abc123 : '[a-z]*'
expr abc123 : '[a-z]*\([0-9]*\)'
