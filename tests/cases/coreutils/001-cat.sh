# cat of files, stdin and -
printf 'a\nb\n' > f1; printf 'c' > f2
cat f1 f2; echo
echo mid | cat f1 - f2; echo
cat missing 2>/dev/null; echo $?
cat f2 f2 > f3; wc -c < f3 | tr -d ' '
