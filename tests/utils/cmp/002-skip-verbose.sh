printf 'xxabcd\n' > a
printf 'yyabce\n' > b
cmp -i 2 a b
echo "rc=$?"
cmp -i 2:2 a b
cmp a b 2 2
echo "rc=$?"
cmp -l -n 3 a b
cmp -bl a b
