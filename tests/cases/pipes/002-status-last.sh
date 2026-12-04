# the status is that of the last command
false | true; echo $?
true | false; echo $?
(exit 3) | (exit 4); echo $?
false | false | (exit 0); echo $?
