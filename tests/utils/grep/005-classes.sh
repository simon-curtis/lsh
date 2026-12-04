printf 'Abc\n123\n \t\nx_y\nhello world\n' > f
grep '[[:digit:]]' f
grep '^[[:upper:]]' f
grep -c '[[:space:]]' f
grep '[^[:alnum:] ]' f
grep '[]x]' f
grep '\w_\w' f
grep -o '\<w[a-z]*' f
