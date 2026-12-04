printf 'a\nb\n' > x
printf 'c\nd\n' > y
paste -s x y
paste -s -d '\n' x y
paste -sd '\t,' x
