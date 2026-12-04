# read -n and -N
read -r -n 3 a <<< 'abcdef'; echo "$a"
read -r -n 10 b <<< 'ab'; echo "$b"
{ read -r -N 4 c; read -r rest; } <<< $'a\nbcde'
echo "${#c} $rest"
