printf 'a\0c\0' > x
printf 'b\0c\0' > y
comm -z x y | tr '\0' '\n'
printf 'a\nb\n' > p
printf 'a\nb\n' > q
comm p q
comm -12 --total p q
comm - q < p
