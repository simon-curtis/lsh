printf 'abc\na.c\nabbc\nac\n(x)\na{2}\n' > f
grep 'a.c' f
grep 'a\.c' f
grep 'ab*c' f
grep 'ab\+c' f
grep 'ab\{2\}c' f
grep '(x)' f
grep 'a{2}' f
grep '^a' f
grep 'c$' f
grep '*' f
echo "rc=$?"
grep 'b\|x' f
