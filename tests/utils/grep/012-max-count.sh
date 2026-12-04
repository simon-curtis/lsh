printf 'a1\nb\na2\na3\nc\n' > f
grep -m2 a f
grep -m1 -A1 a f
grep -m1 -c a f
yes | grep -m3 y
