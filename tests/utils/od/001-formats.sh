printf 'a\0b\tc\001\303\251\n' > f
for a in -c "-t x1 -t c" "" "-An -tx2" -ta "-td1 -tu2 -tx4" "-Ad -tx1 -w8" -tx8 "-to4 -N 5 -j 2" -b "-x -v" "-Ax -tx1" "-tdS -tuL" -tx1c; do
    echo "== od $a"
    od $a f
done
head -c 64 /dev/zero | od -c
head -c 64 /dev/zero | od -v -An -tx1 -w32
