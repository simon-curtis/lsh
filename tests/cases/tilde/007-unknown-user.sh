# a tilde with an unknown user name stays literal
echo ~no_such_user_zz/x
false
echo $?
false
