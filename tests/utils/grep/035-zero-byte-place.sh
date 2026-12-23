printf 'abc\nabc2\nx\0y\nabc\n' > after
printf 'x\0y\nabc\n' > before
printf 'abc\0abc\0x' > inline
printf 'abc\0xyz\0' > ended
printf 'abc\nabc\xff\n\0\n' > both
printf 'abc\nxyz\n' > plain
for locale in C.UTF-8 C; do
    for options in '' -c -l -L -v -cv -o -I -cI -LI -lI -vI -a -m1 -cm2 -x -A1; do
        echo "$locale [$options]:"
        LC_ALL=$locale grep $options abc after before inline ended both plain 2>&1 | tr '\0' '~' | LC_ALL=C sed -n l
        echo "rc=${PIPESTATUS[0]}"
    done
done
for number in {1..9000}; do echo "line $number of text"; done > long
printf 'x\0line\n' >> long
grep -c line long
grep line long > out
echo "rc=$?"
wc -l < out
grep -I line long | wc -l
grep -cI line long
grep line - < long | tail -n 1
