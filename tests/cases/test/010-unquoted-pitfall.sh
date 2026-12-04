# an unquoted empty or spaced value changes the argument count
e=
[ -n $e ] && echo "unquoted -n is true"
[ -z $e ] && echo z
s='a b'
[ $s = 'a b' ] 2>/dev/null; echo $?
[[ $s = 'a b' ]]; echo $?
[ x$e = x ] && echo x-idiom
