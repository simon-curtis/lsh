seq 7 | paste - - -
seq 3 | paste -s -
printf 'a\nb\nc\n' | paste -d, - x 2>&1
printf 'a\nb\n' > x
printf 'q\nr\n' | paste x - x
