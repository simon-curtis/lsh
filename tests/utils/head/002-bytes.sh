printf 'abcdef\nghi\n' > f
head -c 4 f; echo
head -c -3 f; echo
head --bytes=2 f; echo
head -c 1K f | wc -c
