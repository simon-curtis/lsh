printf 'a\nb\nc\nd\ne\nf\na\n' > f
grep -n -C1 -e a -e e f
grep -A1 c f
grep -B2 d f
grep -A1 -n '[ae]' f
grep -2 d f
grep -c -A3 a f
