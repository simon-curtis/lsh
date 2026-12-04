# ; separates lists and the status is that of the last
false; true; echo $?
false && echo x; echo $?
true || echo x; echo $?
echo a; echo b;
false && true
