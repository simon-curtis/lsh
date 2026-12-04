# globstar makes ** cross directories
mkdir -p a/b/c
touch x.c a/y.c a/b/z.c a/b/c/w.c
shopt -s globstar
printf '%s\n' **/*.c
echo --
echo **/
echo --
echo a/**
