# && and || have equal precedence and group to the left
true && echo a || echo b
false && echo a || echo b
true || echo a && echo b
false || false && echo no
echo $?
