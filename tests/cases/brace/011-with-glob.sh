# braces expand first and then each word is globbed
touch a.c a.h b.c
echo *.{c,h}
echo {a,z}*
echo b.{c,h}
