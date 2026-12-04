printf 'abcdef\nghi\n' > f
tail -c 4 f
tail -c +9 f
tail --bytes=2 f
