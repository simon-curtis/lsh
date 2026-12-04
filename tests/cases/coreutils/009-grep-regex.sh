# grep -E -F -x -w -o -l -r
mkdir d
printf 'foo.bar\nfooXbar\nfood\nfoo\n' > d/a
printf 'nothing\n' > d/b
grep -F foo.bar d/a
grep -E '^foo(d|X)' d/a
grep -x foo d/a
grep -w foo d/a
grep -o 'o+*' d/a | head -n 1
grep -l foo d/a d/b
grep -r foo d | sort
grep -e nothing -e food -h d/a d/b
