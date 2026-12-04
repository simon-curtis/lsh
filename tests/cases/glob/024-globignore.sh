# GLOBIGNORE filters the matches
touch a.c a.o b.o .d
GLOBIGNORE='*.o'
echo *
GLOBIGNORE=a.c:.d
echo *
