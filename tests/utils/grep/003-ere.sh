printf 'abc\na.c\nabbc\nac\n(x)\nfoo123\n' > f
grep -E 'ab+c' f
grep -E 'ab?c' f
grep -E '(ab|x)' f
grep -E 'b{2}' f
grep -E '\(x\)' f
grep -E '[0-9]+$' f
grep -E '^(a|f)' f
egrep_like=$(grep -cE 'a|o' f); echo $egrep_like
