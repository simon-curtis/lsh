# without globstar ** acts like *
mkdir -p a/b
touch a/y.c a/b/z.c
echo **/*.c
echo **
