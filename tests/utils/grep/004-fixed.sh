printf 'a.c\nabc\n[x]\n*star\n' > f
grep -F 'a.c' f
grep -F '[x]' f
grep -F '*' f
grep -Fx 'abc' f
grep -F -e a.c -e '[x]' f
