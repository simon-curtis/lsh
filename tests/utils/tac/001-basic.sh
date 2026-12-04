printf '1\n2\n3\n' | tac
printf 'a\nb' | tac
echo
printf 'a,b,c' | tac -s,
echo
printf 'a,b,c,' | tac -s,
echo
printf 'a\nb\n' | tac -b | od -c
printf 'x\ny\n' > f
tac f f
