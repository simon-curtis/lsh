# failglob makes an unmatched pattern an error
shopt -s failglob
( echo *.none ) 2>/dev/null
echo $?
touch ok.c
echo *.c
