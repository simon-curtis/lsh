printf 'a\nb\nc\nd\n' > f
{ head -n 1; cat; } < f
{ head -n 2 >/dev/null; cat; } < f
head -n 100000000 /dev/zero | head -c 5 | od -c | head -1
