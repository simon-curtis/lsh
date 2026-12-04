# $_ is the last argument of the previous command
echo one two three >/dev/null
echo "$_"
mkdir newdir && cd "$_"
echo "${PWD##*/}"
: a 'b c'
echo "$_"
