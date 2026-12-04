# extglob @() and !()
shopt -s extglob
touch a.c a.h a.o b.c readme
echo *.@(c|h)
echo !(*.o)
echo !(*.c|*.h)
echo @(a|b).c
