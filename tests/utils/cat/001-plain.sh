printf 'one\ntwo\n' > a
printf 'three' > b
cat a b
echo
cat < a
printf 'in\n' | cat a - b
echo "rc=$?"
