printf 'x\n' > a
printf 'y\n' > b
head a b
head -q a b
head -v a
printf 'z\n' | head -n 1 a - b
