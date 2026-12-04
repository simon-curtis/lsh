# quoted or escaped pattern characters do not match
touch a.c b.c
echo "*.c" '*'.c \*.c
echo "a"*
x='*.c'
echo "$x"
echo $x
d=.
echo "$d"/*.c
