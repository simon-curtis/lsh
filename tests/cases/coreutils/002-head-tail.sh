# head and tail by lines and bytes
seq 10 > f
head -n 3 f; echo --
head -2 f; echo --
tail -n 2 f; echo --
tail -n +9 f; echo --
head -n -8 f; echo --
head -c 4 f; echo --
tail -c 3 f
